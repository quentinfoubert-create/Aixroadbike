// Fonction Supabase « strava-token »
// Échange le code d'autorisation Strava (ou renouvelle le jeton) côté serveur,
// pour que le « Client Secret » Strava ne soit jamais visible dans le site public.
// Secrets à définir dans Supabase > Edge Functions > Secrets :
//   STRAVA_CLIENT_ID, STRAVA_CLIENT_SECRET
const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "POST uniquement" }, 405);
  try {
    const { grant_type, code, refresh_token } = await req.json();
    const id = Deno.env.get("STRAVA_CLIENT_ID"), secret = Deno.env.get("STRAVA_CLIENT_SECRET");
    if (!id || !secret) return json({ error: "Secrets Strava non configurés sur le serveur" }, 500);
    const body = new URLSearchParams({ client_id: id, client_secret: secret, grant_type: String(grant_type) });
    if (grant_type === "authorization_code" && typeof code === "string") body.set("code", code);
    else if (grant_type === "refresh_token" && typeof refresh_token === "string") body.set("refresh_token", refresh_token);
    else return json({ error: "Requête invalide" }, 400);
    const r = await fetch("https://www.strava.com/oauth/token", { method: "POST", body });
    return json(await r.json(), r.status);
  } catch (e) {
    return json({ error: String(e) }, 500);
  }
});
