// ============================================================================
// PrezHome · Edge Function: product-photo-share
// ============================================================================
// Cuando alguien pone a un producto una foto hecha con su móvil (o de su
// galería), Gemini la mira y, si sale solo ese producto (sin personas, caras,
// documentos ni nada personal), se comparte con todos los hogares en
// product_photo_shared. Así se llenan las fotos que faltan en catálogos como
// el de Lidl.
//   - Recibe { "name": "<nombre en la lista>", "key": "v2|<clave>", "url" }.
//   - La URL tiene que ser una foto subida por el propio hogar
//     (recipe-images/<home_id>/shop_<n>.jpg|png).
//   - Si ya hay foto compartida para ese producto, no la cambia.
//   - Devuelve { shared: true|false }. Nunca rompe la app: es secundario.
// ============================================================================

import { createClient } from "jsr:@supabase/supabase-js@2";
import { encodeBase64 } from "jsr:@std/encoding@1/base64";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const API = "https://generativelanguage.googleapis.com/v1beta";

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

async function flashModels(key: string): Promise<string[]> {
  try {
    const res = await fetch(`${API}/models?key=${key}`, {
      signal: AbortSignal.timeout(5000),
    });
    if (!res.ok) return [];
    const data = await res.json();
    return (data?.models ?? [])
      // deno-lint-ignore no-explicit-any
      .filter((m: any) =>
        m?.supportedGenerationMethods?.includes("generateContent")
      )
      // deno-lint-ignore no-explicit-any
      .map((m: any) => String(m.name))
      .filter((n: string) =>
        n.includes("flash") && !/image|tts|audio|live|embedding/.test(n)
      )
      .sort((a: string, b: string) => b.localeCompare(a));
  } catch (_) {
    return [];
  }
}

/** ¿Se puede enseñar a todos? null si Gemini no ha podido mirarla. */
export async function isSafeProductPhoto(
  apiKey: string,
  name: string,
  bytes: Uint8Array,
  mime: string,
): Promise<boolean | null> {
  const parts = [
    {
      text: `Revisas una foto que alguien hizo con su móvil a un producto de
la compra para enseñarla a otros usuarios de una app de lista de la compra.
Producto: "${name}".

Solo vale si se cumple TODO:
- Se ve claramente ese producto (o su envase), como protagonista.
- No sale ninguna persona, cara, mano en primer plano, ni mascota.
- No se ven documentos, pantallas, tickets, direcciones, matrículas ni otros
  datos personales; ni el interior de una casa como tema de la foto.
- Nada ofensivo, sexual o violento.
Si dudas, no vale.`,
    },
    { inline_data: { mime_type: mime, data: encodeBase64(bytes) } },
    {
      text:
        `Devuelve SOLO JSON: {"seen": "<qué se ve, 3 a 6 palabras>", "ok": true o false}`,
    },
  ];
  for (const model of (await flashModels(apiKey)).slice(0, 3)) {
    try {
      const res = await fetch(`${API}/${model}:generateContent?key=${apiKey}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          contents: [{ parts }],
          generationConfig: {
            responseMimeType: "application/json",
            temperature: 0,
          },
        }),
        signal: AbortSignal.timeout(20000),
      });
      if (!res.ok) {
        if (res.status === 401 || res.status === 403) return null;
        continue;
      }
      const data = await res.json();
      const text = data?.candidates?.[0]?.content?.parts?.[0]?.text;
      if (typeof text !== "string") continue;
      const out = JSON.parse(text.replace(/^```(json)?|```$/g, "").trim());
      if (typeof out?.ok === "boolean") return out.ok;
    } catch (e) {
      console.error(`${model}:`, e);
    }
  }
  return null;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") return json({ error: "Método no permitido" }, 405);
  try {
    const geminiKey = Deno.env.get("GEMINI_API_KEY");
    const supabaseUrl = Deno.env.get("SUPABASE_URL");
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
    if (!geminiKey || !supabaseUrl || !serviceKey) {
      return json({ shared: false });
    }

    const jwt = (req.headers.get("Authorization") ?? "")
      .replace("Bearer ", "").trim();
    if (!jwt) return json({ error: "No autenticado" }, 401);
    const admin = createClient(supabaseUrl, serviceKey);
    const { data: userData, error: userErr } = await admin.auth.getUser(jwt);
    if (userErr || !userData?.user) {
      return json({ error: "Sesión inválida" }, 401);
    }

    const body = await req.json().catch(() => ({}));
    const name = String(body?.name ?? "").trim().slice(0, 80);
    const key = String(body?.key ?? "").trim();
    const url = String(body?.url ?? "").trim();
    if (!name || !/^v2\|[\p{L}\p{N} .,%/()+-]{1,117}$/u.test(key)) {
      return json({ shared: false });
    }

    const { data: profile } = await admin
      .from("profiles")
      .select("home_id")
      .eq("id", userData.user.id)
      .maybeSingle();
    const homeId = profile?.home_id as string | undefined;
    if (!homeId) return json({ shared: false });

    // Solo fotos que ha subido este hogar.
    const base = admin.storage.from("recipe-images").getPublicUrl("").data
      .publicUrl.replace(/\/$/, "");
    const m = url.match(
      /\/recipe-images\/([0-9a-f-]{36})\/(shop_\d+\.(jpg|png))$/,
    );
    if (!url.startsWith(`${base}/`) || !m || m[1] !== homeId) {
      return json({ shared: false });
    }

    const { data: existing } = await admin
      .from("product_photo_shared")
      .select("url")
      .eq("name_normalized", key)
      .maybeSingle();
    if (existing?.url) return json({ shared: false });

    const { data: file, error: dlErr } = await admin.storage
      .from("recipe-images")
      .download(`${homeId}/${m[2]}`);
    if (dlErr || !file) return json({ shared: false });
    const bytes = new Uint8Array(await file.arrayBuffer());
    if (bytes.length > 2_500_000) return json({ shared: false });
    const mime = m[3] === "png" ? "image/png" : "image/jpeg";

    const ok = await isSafeProductPhoto(geminiKey, name, bytes, mime);
    if (ok !== true) return json({ shared: false });

    const { error } = await admin.from("product_photo_shared").upsert({
      name_normalized: key,
      url,
    }, { onConflict: "name_normalized", ignoreDuplicates: true });
    if (error) {
      console.error("insert:", error.message);
      return json({ shared: false });
    }
    return json({ shared: true });
  } catch (e) {
    console.error("product-photo-share:", e);
    return json({ shared: false });
  }
});
