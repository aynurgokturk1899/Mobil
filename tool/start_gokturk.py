import os
import sys
import subprocess
import time
import socket
from http.client import HTTPConnection
from pathlib import Path

root = Path(os.environ.get("GOKTURK_ROOT", Path.home() / "Desktop/jakarta2-main"))
adb = Path(os.environ["LOCALAPPDATA"]) / "Android/Sdk/platform-tools/adb.exe"
bridge = Path(__file__).with_name("gokturk_bridge.py").resolve()


def active(port):
    with socket.socket() as sock:
        sock.settimeout(1)
        return sock.connect_ex(("127.0.0.1", port)) == 0


def check():
    conn = HTTPConnection("127.0.0.1", 8766, timeout=160)
    try:
        conn.request("POST", "/ask", b'{"question":"Hap listemi nasil bulabilirim?"}',
                     {"Host":"127.0.0.1:8765","Content-Type":"application/json","X-Local-Chat":"1"})
        response = conn.getresponse()
        if response.getheader("X-Gokturk-Route") != "lora":
            raise RuntimeError("LoRA test failed")
        print(response.read().decode())
    finally:
        conn.close()


if __name__ == "__main__":
    target = "-d" if "--phone" in sys.argv else "-e"
    if target == "-d":
        if subprocess.run([adb, target, "get-state"]).returncode:
            sys.exit("Telefonu USB ile baglayin ve USB hata ayiklama iznini onaylayin.")
        shortcut = Path.home() / "Desktop/GokturkAI.lnk"
        if not active(8765) and shortcut.is_file():
            os.startfile(str(shortcut))
            for _ in range(60):
                if active(8765):
                    break
                time.sleep(1)
    if not active(8765):
        sys.exit("Once masaustundeki GokturkAI uygulamasini acin.")
    if not active(8766):
        proc = subprocess.Popen([root / ".venv/Scripts/python.exe", "-B", bridge],
            creationflags=subprocess.CREATE_NO_WINDOW, stdin=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        for _ in range(80):
            if proc.poll() is not None:
                sys.exit("Gokturk bridge failed to start")
            if active(8766):
                break
            time.sleep(.25)
    subprocess.run([adb, target, "reverse", "tcp:8765", "tcp:8766"], check=True)
    subprocess.run([adb, target, "reverse", "--list"], check=True)
    check()
    print("GokturkAI baglantisi hazir.")
