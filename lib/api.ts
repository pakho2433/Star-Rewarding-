const endpoint = import.meta.env.DEV
  ? "/api/system"
  : "https://wdbmlxdqrwopzbykhxsu.supabase.co/functions/v1/spark-system";
const sessionKey = "spark-demo-session-v2";
export async function apiFetch(options: RequestInit = {}) {
  const headers = new Headers(options.headers);
  const token = localStorage.getItem(sessionKey);
  if (token) headers.set("Authorization", "Bearer " + token);
  const response = await fetch(endpoint, {
    ...options,
    headers,
    cache: "no-store",
  });
  const data = (await response.json()) as Record<string, unknown>;
  if (response.ok && typeof data.sessionToken === "string") {
    localStorage.setItem(sessionKey, data.sessionToken);
    delete data.sessionToken;
  }
  if (
    response.ok &&
    data.ok === true &&
    options.body &&
    JSON.parse(String(options.body)).action === "logout"
  )
    localStorage.removeItem(sessionKey);
  return { ok: response.ok, status: response.status, json: async () => data };
}
