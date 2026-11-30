// This endpoint authenticates its own opaque test sessions. No platform account is required.
const allowed = new Set([
  "https://yuetki1999.github.io",
  "http://127.0.0.1:5175",
  "http://localhost:5175",
]);
Deno.serve(async (req: Request) => {
  const origin = req.headers.get("origin");
  const headers: Record<string, string> = {
    "Content-Type": "application/json",
    "Cache-Control": "no-store",
    Vary: "Origin",
    "Access-Control-Allow-Methods": "GET,POST,OPTIONS",
    "Access-Control-Allow-Headers": "authorization,content-type",
    "Access-Control-Max-Age": "600",
  };
  if (origin && allowed.has(origin))
    headers["Access-Control-Allow-Origin"] = origin;
  const reply = (data: unknown, status = 200) =>
    new Response(JSON.stringify(data), { status, headers });
  if (origin && !allowed.has(origin))
    return reply({ error: "ORIGIN_REJECTED" }, 403);
  if (req.method === "OPTIONS")
    return new Response(null, { status: 204, headers });
  if (!["GET", "POST"].includes(req.method))
    return reply({ error: "METHOD_NOT_ALLOWED" }, 405);
  try {
    let body: Record<string, unknown> = { action: "read" };
    if (req.method === "POST") {
      try {
        body = await req.json();
      } catch {
        return reply({ error: "INVALID_JSON" }, 400);
      }
    }
    if (!body || typeof body !== "object" || Array.isArray(body))
      return reply({ error: "INVALID_JSON" }, 400);
    if (body.action === "pin_reset") {
      const values = new Uint32Array(1);
      do { crypto.getRandomValues(values); } while (values[0] >= 4294800000);
      body.newPin = String(100000 + values[0] % 900000);
    }
    let token = (req.headers.get("authorization") ?? "").replace(
      /^Bearer /,
      "",
    );
    if (body.action === "login")
      token =
        crypto.randomUUID().replaceAll("-", "") +
        crypto.randomUUID().replaceAll("-", "");
    if (token && !/^[a-f0-9]{64}$/.test(token)) token = "";
    const digest = await crypto.subtle.digest(
      "SHA-256",
      new TextEncoder().encode(token),
    );
    const hash = Array.from(new Uint8Array(digest), (v) =>
      v.toString(16).padStart(2, "0"),
    ).join("");
    const key = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const response = await fetch(
      Deno.env.get("SUPABASE_URL") + "/rest/v1/rpc/spark_api",
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          apikey: key,
          Authorization: "Bearer " + key,
        },
        body: JSON.stringify({ p_session: token ? hash : "", p_body: body }),
      },
    );
    const result = await response.json();
    if (!response.ok) {
      console.error("Database operation failed", result.code);
      return reply({ error: "SERVER_ERROR" }, 500);
    }
    const status = result.__http ?? 200;
    delete result.__http;
    if (body.action === "login" && status === 200) result.sessionToken = token;
    return reply(result, status);
  } catch (e) {
    console.error("Request failed", e instanceof Error ? e.message : "unknown");
    return reply({ error: "SERVER_ERROR" }, 500);
  }
});
