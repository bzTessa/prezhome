// ============================================================================
// PrezHome · Edge Function: scan-ticket
// ============================================================================
// Lee la foto de un ticket con Gemini (visión) y extrae tienda, fecha y la
// lista de productos con precio y cantidad. Usa la "memoria" de correcciones
// del hogar (product_aliases) para no repetir errores de abreviaturas.
//
// Seguridad: valida JWT, obtiene home_id con service_role, controla el límite
// mensual de IA (consume_ai_credit). La API key vive como secreto del servidor.
//
// Despliegue:
//   supabase functions deploy scan-ticket
// (usa el mismo secreto GEMINI_API_KEY ya configurado)
// ============================================================================

import { createClient } from "jsr:@supabase/supabase-js@2";
import { aiLimitMessage, serveAi } from "../_shared/ai_limit.ts";
import { recipeLocale } from "../_shared/recipe_locale.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

// Descubre los modelos de Gemini con visión disponibles para la key, ordenados
// (flash primero). Devuelve una lista para poder reintentar si alguno da 404.
async function pickModels(apiKey: string): Promise<string[]> {
  try {
    const res = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models?key=${apiKey}`,
      { signal: AbortSignal.timeout(8000) },
    );
    if (!res.ok) return [];
    const data = await res.json();
    const models: string[] = (data?.models ?? [])
      .filter((m: any) =>
        Array.isArray(m?.supportedGenerationMethods) &&
        m.supportedGenerationMethods.includes("generateContent")
      )
      .map((m: any) => m.name as string)
      .filter((n: string) =>
        !/embedding|aqa|tts|image|live|audio|robotics|computer-use/.test(n)
      );
    // Prioriza flash; luego los de version mas alta (heuristica por nombre).
    models.sort((a, b) => {
      const fa = a.includes("flash") ? 0 : 1;
      const fb = b.includes("flash") ? 0 : 1;
      if (fa !== fb) return fa - fb;
      return b.localeCompare(a); // nombres "mayores" primero (3.8 antes que 2.5)
    });
    return models;
  } catch (_e) {
    return [];
  }
}

function buildPrompt(
  aliases: { raw_name: string; correct_name: string }[],
  language: string,
): string {
  const aliasText = aliases.length > 0
    ? "Correcciones aprendidas (si ves el texto de la izquierda, usa el nombre de la derecha):\n" +
      aliases.map((a) => `- "${a.raw_name}" => "${a.correct_name}"`).join("\n")
    : "No hay correcciones previas.";

  return `Eres un asistente que lee tickets de compra de supermercado. Analiza la
imagen del ticket y extrae los datos.

${aliasText}

Devuelve SOLO un objeto JSON válido (sin markdown) con esta forma:
{
  "merchant": string,        // nombre de la tienda
  "purchased_at": string,    // fecha en formato YYYY-MM-DD si aparece, si no ""
  "total_amount": number,    // total del ticket
  "items": [
    {
      "raw_name": string,    // texto EXACTO tal como aparece en el ticket
      "name": string,        // nombre legible y corregido en ${language}
      "category": string,    // una de: verdura, fruta, carne, pescado, lacteos, preparados, panaderia, cereales, conservas, congelados, dulces, bebidas, especias, higiene, limpieza, hogar, otros
      "quantity": number,
      "pack_size": string,   // tamaño o peso impreso ("500 g", "1,5 L"), si no ""
      "units_per_pack": number, // unidades dentro de cada paquete (ver abajo)
      "unit_price": number,  // precio por unidad o €/kg si se pesa, si no el total de la linea
      "total_price": number  // precio total de esa linea
    }
  ]
}

Categorías: "preparados" = platos hechos (tortilla, pizza, ensaladilla,
croquetas, lasaña…); "cereales" = pasta, arroz, legumbres, avena y harina;
"dulces" = chocolate, postres, bollería dulce, golosinas, patatas fritas y
frutos secos; "congelados" = helados y todo lo que se vende congelado;
"higiene" = cuidado personal (gel, champú, pasta de dientes…); "hogar" = bolsas,
pilas, bombillas, papel de aluminio. Usa "otros" solo si no encaja nada.
El ticket puede estar en catalán u otro idioma: el "name" va siempre en
${language}, con la palabra que se usa de verdad en ese idioma. Traduce, no
adaptes la palabra catalana: GALTES = carrilleras (nunca "galtas"), PERNIL =
jamón, LLOM = lomo, BOTIFARRA = butifarra, PORC = cerdo, VEDELLA = ternera,
XAI = cordero, POLLASTRE = pollo, LLUÇ = merluza, BACALLÀ = bacalao, SÍPIA =
sepia, MUSCLOS = mejillones, TRUITA = tortilla, XOCOLATA = chocolate, CIVADA =
avena, LLET = leche, FORMATGE = queso, MANTEGA = mantequilla, OUS = huevos,
TOMÀQUET = tomate, PASTANAGA = zanahoria, CEBA = cebolla, ALL = ajo, ENCIAM =
lechuga, PEBROT = pimiento, CARBASSÓ = calabacín, ALBERGÍNIA = berenjena,
MONGETA = judía, PÈSOL = guisante, CIGRONS = garbanzos, LLENTIES = lentejas,
POMA = manzana, PRÉSSEC = melocotón, MADUIXA = fresa, TARONJA = naranja,
PLÀTAN = plátano, PA = pan, FARINA = harina, SUCRE = azúcar, OLI = aceite,
AIGUA = agua, VI = vino, SABÓ = jabón, RENTAPLATS = lavavajillas.

"quantity" es lo que dice el ticket (paquetes o kilos). Si el ticket muestra
un producto pesado (por ejemplo "0,582 kg x 6,95 €/kg = 4,04"), pon
"quantity": 0.582, "unit_price": 6.95, "total_price": 4.04 y "pack_size": "".
Si el ticket dice el peso o volumen del envase ("500 g", "1,5 L") con
"quantity" entera (1, 2…), ponlo en "pack_size". "units_per_pack" es
cuántas piezas iguales trae cada paquete: 2 si es una caja de 2 coulants, 4
para un pack de 4 yogures, 12 para una docena de huevos. Ponlo solo si lo dice
el ticket ("2U", "PACK 6", "4X125G") o si ese producto en esa tienda se vende
siempre así (el coulant de Mercadona trae 2). Si no lo sabes, 1. A granel o
por peso, 1.

Corrige las abreviaturas a nombres legibles en "name" (aplica las correcciones
aprendidas si encajan). Mantén el texto original en "raw_name". Si un dato no se
ve, usa "" o 0. No inventes productos que no estén en el ticket.`;
}

serveAi("scan_ticket", async (req, useCredit) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") return json({ error: "Método no permitido" }, 405);

  try {
    const geminiKey = Deno.env.get("GEMINI_API_KEY");
    const supabaseUrl = Deno.env.get("SUPABASE_URL");
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
    if (!geminiKey || !supabaseUrl || !serviceKey) {
      return json({ error: "Configuración del servidor incompleta" }, 500);
    }

    const jwt = (req.headers.get("Authorization") ?? "")
      .replace("Bearer ", "")
      .trim();
    if (!jwt) return json({ error: "No autenticado" }, 401);

    const admin = createClient(supabaseUrl, serviceKey);
    const { data: userData, error: userErr } = await admin.auth.getUser(jwt);
    if (userErr || !userData?.user) return json({ error: "Sesión inválida" }, 401);
    const userId = userData.user.id;

    const { data: profile, error: profErr } = await admin
      .from("profiles")
      .select("home_id")
      .eq("id", userId)
      .maybeSingle();
    if (profErr) {
      return json({ error: `No se pudo leer el perfil: ${profErr.message}` }, 500);
    }
    if (!profile?.home_id) {
      return json({ error: "El usuario no pertenece a ningún hogar" }, 400);
    }
    const homeId = profile.home_id as string;

    const body = await req.json().catch(() => ({}));
    const imageBase64 = (body?.image_base64 ?? "").toString();
    const mimeType = (body?.mime_type ?? "image/jpeg").toString();
    if (!imageBase64) {
      return json({ error: "Falta la imagen del ticket" }, 400);
    }

    // Límite mensual de IA
    const credit = await useCredit(admin, homeId);
    if (credit === "error") {
      return json({ error: "No se pudo verificar el límite de uso" }, 500);
    }
    if (credit === "limit") return json({ error: aiLimitMessage() }, 429);

    // Cargar correcciones aprendidas del hogar (memoria)
    const { data: aliasRows } = await admin
      .from("product_aliases")
      .select("raw_name, correct_name")
      .eq("home_id", homeId)
      // "ean:…" son códigos de barras que el hogar asoció a mano, no textos
      // de ticket.
      .not("raw_name", "like", "ean:%")
      .limit(200);
    const aliases = (aliasRows ?? []) as {
      raw_name: string;
      correct_name: string;
    }[];

    const models = await pickModels(geminiKey);
    if (models.length === 0) {
      return json(
        { error: "No hay modelos de Gemini disponibles para tu clave." },
        502,
      );
    }

    const requestBody = JSON.stringify({
      contents: [
        {
          parts: [
            { text: buildPrompt(aliases, recipeLocale(body).language) },
            { inline_data: { mime_type: mimeType, data: imageBase64 } },
          ],
        },
      ],
      generationConfig: { responseMimeType: "application/json" },
    });

    let geminiData: any;
    let lastError = "";
    // Como mucho 3 modelos y 25 s cada uno: un ticket tardó 44 s probando
    // modelos saturados y en el móvil parecía colgado.
    const started = Date.now();
    for (const model of models.slice(0, 3)) {
      if (Date.now() - started > 45_000) break;
      let res: Response;
      try {
        res = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/${model}:generateContent?key=${geminiKey}`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: requestBody,
            signal: AbortSignal.timeout(25_000),
          },
        );
      } catch (e) {
        lastError = `${model}: ${e}`;
        console.error("Gemini timeout:", lastError);
        continue;
      }
      if (res.ok) {
        geminiData = await res.json();
        break;
      }
      lastError = `${model}: HTTP ${res.status} — ${await res.text()}`;
      console.error("Gemini error:", lastError);
      // 401/403 = problema de clave, no tiene sentido reintentar
      if (res.status === 401 || res.status === 403) break;
      // 404 (modelo retirado) u otros: probamos el siguiente modelo
    }

    if (geminiData === undefined) {
      return json(
        { error: `Error del servicio -> ${lastError.substring(0, 300)}` },
        502,
      );
    }

    const text: string | undefined =
      geminiData?.candidates?.[0]?.content?.parts?.[0]?.text;
    if (!text) return json({ error: "No llegaron datos del ticket" }, 502);

    let parsed: unknown;
    try {
      parsed = JSON.parse(text);
    } catch (_e) {
      return json({ error: "Respuesta con un formato inesperado" }, 502);
    }

    return json({ ticket: parsed });
  } catch (e) {
    console.error(e);
    return json({ error: "Error inesperado en el servidor" }, 500);
  }
});
