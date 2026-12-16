// Public endpoint. Only the verified account may bind its own identifier.
const base = Deno.env.get("SUPABASE_URL")!;
const service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const anon = Deno.env.get("SUPABASE_ANON_KEY")!;
const secret = Deno.env.get("IDENTITY_PEPPER");
const headers = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, apikey, x-client-info, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Cache-Control": "no-store",
};
function reply(status: number, body: object = {}) {
  return Response.json(body, { status, headers });
}
async function digest(input: string) {
  const encoder = new TextEncoder();
  const key = await crypto.subtle.importKey("raw", encoder.encode(secret),
    { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const bytes = await crypto.subtle.sign("HMAC", key, encoder.encode(input));
  return Array.from(new Uint8Array(bytes), b => b.toString(16).padStart(2, "0")).join("");
}
async function rpc(name: string, data: object) {
  const res = await fetch(base + "/rest/v1/rpc/" + name, {
    method: "POST", body: JSON.stringify(data),
    headers: { apikey: service, Authorization: "Bearer " + service, "Content-Type": "application/json" },
  });
  if (!res.ok) throw new Error("RPC");
  return res.json();
}
Deno.serve(async req => {
  if (req.method === "OPTIONS") return new Response(null, { headers });
  if (req.method !== "POST") return reply(405);
  if (!secret || secret.length < 32 || !service || !anon) return reply(503);
  try {
    const { action, identifier, password } = await req.json();
    if (typeof identifier !== "string" || !identifier.trim() || identifier.length > 256) return reply(400);
    const id = identifier.trim();
    const numeric = /^[0-9]{11}$/.test(id);
    const fingerprint = numeric ? await digest("tc:" + id) : null;
    if (action === "bind") {
      if (!numeric || id.startsWith("0")) return reply(400);
      const auth = await fetch(base + "/auth/v1/user", {
        headers: { apikey: anon, Authorization: req.headers.get("Authorization") ?? "" },
      });
      if (!auth.ok) return reply(401);
      const user = await auth.json();
      if (!user.id || !user.email_confirmed_at) return reply(403);
      const ok = await rpc("bind_login_id", { account: user.id, fingerprint });
      return reply(ok ? 200 : 409, { ok });
    }
    if (action !== "login" || typeof password !== "string" || !password) return reply(400);
    const [match] = await rpc("resolve_login", {
      alias_name: numeric ? null : id, fingerprint, throttle_key: await digest("rate:" + id),
    });
    if (!match) return reply(401);
    const token = await fetch(base + "/auth/v1/token?grant_type=password", {
      method: "POST", headers: { apikey: anon, "Content-Type": "application/json" },
      body: JSON.stringify({ email: match.address, password }),
    });
    if (!token.ok) return reply(token.status === 429 ? 429 : 401);
    const result = await token.json();
    if (result.user?.id !== match.account || !result.refresh_token) return reply(401);
    return reply(200, { refresh_token: result.refresh_token });
  } catch {
    return reply(503);
  }
});
