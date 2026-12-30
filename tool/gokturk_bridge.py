"""Mobile bridge: preserve the desktop API and use the trained menu adapter."""
import sys
import json
import os
from pathlib import Path
from http.client import HTTPConnection
from http.server import BaseHTTPRequestHandler, HTTPServer

ROOT = Path(os.environ.get("GOKTURK_ROOT", Path.home() / "Desktop" / "jakarta2-main"))
sys.path.insert(0, str(ROOT / "local_ai"))
os.environ["HF_HUB_OFFLINE"] = "1"
from health import normalize, respond

LABELS = {
    "İlaçlarım": "Alt menüde İlaçlarım sekmesini aç.",
    "Yemek Çizelgem": "Alt menüde Yemekler sekmesini aç.",
    "Mesajlarım": "Mesajlar sekmesinden onaylı uzmanını seçip Mesaj yaz düğmesine dokun.",
    "Sağlık Oyunu": "Alt menüde Oyun sekmesine dokun.",
    "Çıkış Yap": "Hasta panelinin sağ üstündeki çıkış simgesine dokun.",
    "Sağlık Asistanım": "İlaçlarım ve Yemekler sekmelerinde görmek istediğin günü seç.",
}
GROUPS = json.loads((ROOT / "local_ai/examples.json").read_text(encoding="utf-8-sig"))
KNOWN = {normalize(q): g["menu"] for g in GROUPS for q in g["questions"]}


def desktop(body):
    conn = HTTPConnection("127.0.0.1", 8765, timeout=110)
    try:
        conn.request("POST", "/ask", body, {"Content-Type":"application/json","X-Local-Chat":"1"})
        response = conn.getresponse()
        if response.status != 200:
            raise RuntimeError("Desktop unavailable")
        return response.read().decode()
    finally:
        conn.close()


def route(q, history, body):
    # Preserve the desktop safety checks before considering menu navigation.
    marker = object()
    decision = respond(q, lambda _: marker, lambda *_: None, history)
    key = normalize(q)
    if decision is marker or key in KNOWN:
        try:
            from assistant import reply
            prediction = normalize(reply(q))
            matches = [name for name in LABELS if normalize(name) in prediction]
            if len(matches) == 1 and KNOWN.get(key, matches[0]) == matches[0]:
                return "lora", LABELS[matches[0]]
        except Exception as exc:
            print("LoRA unavailable:", type(exc).__name__, flush=True)
        if key in KNOWN:
            return "menu", LABELS[KNOWN[key]]
    return "desktop", desktop(body)


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def do_POST(self):
        self.connection.settimeout(6)
        if (self.path != "/ask" or self.headers.get("Host") != "127.0.0.1:8765"
                or self.headers.get("X-Local-Chat") != "1"
                or self.headers.get_content_type() != "application/json"):
            return self.send_error(403)
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 32768:
                return self.send_error(413)
            body = self.rfile.read(size)
            data = json.loads(body)
            q = data["question"].strip()
            history = data.get("history", [])
            if (not 0 < len(q) <= 300 or not isinstance(history, list) or len(history)>3
                    or any(not isinstance(p,list) or len(p)!=2 or not all(isinstance(t,str) for t in p) for p in history)):
                return self.send_error(400)
        except (ValueError, KeyError, TypeError, AttributeError):
            return self.send_error(400)
        try:
            source, text = route(q, history, body)
        except Exception:
            return self.send_error(503)
        answer = text.encode()
        self.send_response(200)
        self.send_header("X-Gokturk-Route", source)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.send_header("Content-Length", str(len(answer)))
        self.end_headers()
        self.wfile.write(answer)


if __name__ == "__main__":
    with HTTPServer(("127.0.0.1", 8766), Handler) as server:
        import assistant  # Load weights before accepting mobile traffic.
        server.serve_forever()
