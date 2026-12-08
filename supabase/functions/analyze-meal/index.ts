// ============================================================================
// PrezHome · Edge Function: analyze-meal
// ============================================================================
// Lee la foto de un plato con Gemini (visión) e identifica los alimentos,
// estimando por cada uno sus calorías y macros (proteína, carbohidratos,
// grasa). La estimación por foto es APROXIMADA: la usuaria debe revisarla y
// corregirla antes de registrarla en su diario personal.
//
// Con mode: "pantry" mira en cambio una foto de la nevera, el congelador o la
// despensa y lista los productos que se ven (nombre genérico y cuántos), para
// que la app los proponga en una lista revisable antes de guardarlos.
// Con mode: "medicine" lee la caja (o varias) de un medicamento para el
// Botiquín: nombre tal como viene, forma, unidades de la caja y caducidad.
// Solo lee lo impreso: no da indicaciones médicas.
// Mismo cupo (meal_photo): en "Tu plan" sale como fotos de platos y nevera.
//
// Seguridad: valida JWT, obtiene home_id con service_role, controla el límite
// mensual de IA (consume_ai_credit). El crédito de IA es por hogar aunque el
// diario sea personal. La API key vive como secreto del servidor.
//
// Despliegue AUTOMÁTICO por CI (deploy.yml) al mergear a main.
//   supabase functions deploy analyze-meal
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
    );
    if (!res.ok) return [];
    const data = await res.json();
    const models: string[] = (data?.models ?? [])
      .filter((m: any) =>
        Array.isArray(m?.supportedGenerationMethods) &&
        m.supportedGenerationMethods.includes("generateContent")
      )
      .map((m: any) => m.name as string)
      .filter((n: string) => !n.includes("embedding") && !n.includes("aqa"));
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

function buildPrompt(language: string): string {
  return `Eres un asistente de nutrición que mira la foto de un plato de comida.
Identifica los ALIMENTOS que ves en la imagen y estima, para cada uno, su
cantidad y sus valores nutricionales.

IMPORTANTE: la estimación a partir de una foto es APROXIMADA. No tienes forma de
pesar los alimentos con exactitud, así que da tu mejor estimación razonable. La
persona revisará y corregirá estos datos antes de guardarlos.

Devuelve SOLO un objeto JSON válido (sin markdown, sin texto alrededor) con esta
forma exacta:
{
  "items": [
    {
      "name": string,            // nombre del alimento en ${language}
      "estimated_grams": number, // cantidad aproximada en gramos (opcional, 0 si no puedes estimarla)
      "calories": number,        // calorías aproximadas de esa cantidad (kcal)
      "protein": number,         // proteína aproximada en gramos
      "carbs": number,           // carbohidratos aproximados en gramos
      "fat": number              // grasa aproximada en gramos
    }
  ],
  "total_calories": number,      // suma aproximada de las calorías de todos los items
  "note": string                // nota breve en ${language} (p. ej. qué cuesta ver en la foto)
}

Reglas:
- Usa 0 en cualquier valor numérico que no puedas estimar.
- Si no reconoces ninguna comida en la imagen, devuelve "items" como lista vacía ([]) y "total_calories" en 0.
- No inventes alimentos que no se vean en el plato.`;
}

function buildTextPrompt(language: string, description: string): string {
  return `Una persona acaba de comer o beber esto y quiere apuntarlo en su diario:
"${description.replace(/"/g, "'")}"

Estima, para cada alimento o bebida que menciona, la cantidad y los valores
nutricionales. Si no dice la cantidad, supón una ración normal. La persona podrá
corregirlo después.

Devuelve SOLO un objeto JSON válido (sin markdown, sin texto alrededor) con esta
forma exacta:
{
  "items": [
    {
      "name": string,            // nombre corto del alimento en ${language}, con la cantidad si ayuda ("Mantecado", "2 tostadas con aceite")
      "estimated_grams": number, // cantidad aproximada en gramos (0 si no puedes estimarla)
      "calories": number,        // kcal de esa cantidad
      "protein": number,         // gramos
      "carbs": number,           // gramos
      "fat": number              // gramos
    }
  ],
  "total_calories": number,
  "note": string
}

Reglas:
- Un elemento por alimento distinto; no inventes nada que no se mencione.
- Usa 0 en lo que no puedas estimar.
- Si el texto no es comida ni bebida, "items" vacío.`;
}

function buildPantryPrompt(language: string): string {
  return `Miras una foto de una nevera, un congelador o una despensa de casa.
Lista los PRODUCTOS que se ven con claridad para apuntarlos en el inventario.

Devuelve SOLO un objeto JSON válido (sin markdown, sin texto alrededor) con esta
forma exacta:
{
  "place": string,      // "nevera", "congelador", "despensa" u "otro": dónde está hecha la foto
  "items": [
    {
      "name": string,     // nombre genérico del producto en ${language}, SIN marca ("Leche semidesnatada", "Yogur natural", "Huevos")
      "quantity": number  // cuántas unidades o envases se ven (huevos: huevos; fruta suelta: piezas). 1 si no se puede contar
    }
  ],
  "note": string        // nota breve en ${language}: qué no se distingue bien (envases tapados, tápers opacos…)
}

Reglas:
- Solo lo que se ve. No inventes productos que suelen estar en una nevera.
- Nada de marcas ni de tamaños en el nombre; un producto por línea (dos yogures iguales: quantity 2).
- Si un envase o táper no deja ver qué contiene, no lo pongas: menciónalo en "note".
- Como mucho 40 productos. Si no ves ningún producto, "items" vacío.`;
}

function buildMedicinePrompt(language: string): string {
  return `Miras una foto de una o varias cajas o envases de medicamentos o de
botiquín (tiritas, suero, termómetro…) de una casa. Lee lo que viene IMPRESO
para apuntarlos en el botiquín de casa.

Devuelve SOLO un objeto JSON válido (sin markdown, sin texto alrededor) con esta
forma exacta:
{
  "items": [
    {
      "name": string,          // nombre corto como viene en la caja, con la dosis si la pone ("Ibuprofeno 600 mg", "Dalsy", "Tiritas")
      "form": string,          // una de: pills, syrup, sachets, drops, cream, spray, inhaler, firstaid, other
      "units_per_box": number, // cuántas trae (comprimidos, sobres, ml, tiritas…); 0 si no se lee
      "expires": string        // caducidad "AAAA-MM" si se lee (CAD, EXP, "Caducidad"); "" si no se ve
    }
  ],
  "note": string             // nota breve en ${language}: qué no se lee bien (p. ej. la fecha está en la solapa)
}

Reglas:
- Solo lee lo impreso. No des indicaciones, dosis ni consejos médicos.
- Una caja por elemento; dos cajas iguales, dos elementos.
- No inventes fechas: si no se ve la caducidad, "expires" vacío.
- No confundas el lote (LOT) ni la fecha de fabricación con la caducidad.
- Como mucho 20 elementos. Si no ves ningún medicamento, "items" vacío.
- "note" en ${language}.`;
}

serveAi("meal_photo", async (req, useCredit) => {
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
    const isText = body?.mode === "text";
    const description = (body?.text ?? "").toString().trim().slice(0, 300);
    if (isText) {
      if (!description) return json({ error: "Falta qué has comido" }, 400);
    } else if (!imageBase64) {
      return json({ error: "Falta la foto" }, 400);
    }

    // Límite mensual de IA (por hogar, aunque el diario sea personal)
    const credit = await useCredit(admin, homeId);
    if (credit === "error") {
      return json({ error: "No se pudo verificar el límite de uso" }, 500);
    }
    if (credit === "limit") return json({ error: aiLimitMessage() }, 429);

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
            {
              text: isText
                ? buildTextPrompt(recipeLocale(body).language, description)
                : body?.mode === "pantry"
                ? buildPantryPrompt(recipeLocale(body).language)
                : body?.mode === "medicine"
                ? buildMedicinePrompt(recipeLocale(body).language)
                : buildPrompt(recipeLocale(body).language),
            },
            ...(isText
              ? []
              : [{ inline_data: { mime_type: mimeType, data: imageBase64 } }]),
          ],
        },
      ],
      generationConfig: { responseMimeType: "application/json" },
    });

    let geminiData: any;
    let lastError = "";
    for (const model of models) {
      const res = await fetch(
        `https://generativelanguage.googleapis.com/v1beta/${model}:generateContent?key=${geminiKey}`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: requestBody,
        },
      );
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
    if (!text) return json({ error: "No llegaron datos de la foto" }, 502);

    let parsed: unknown;
    try {
      parsed = JSON.parse(text);
    } catch (_e) {
      return json({ error: "Respuesta con un formato inesperado" }, 502);
    }

    return json({ meal: parsed });
  } catch (e) {
    console.error(e);
    return json({ error: "Error inesperado en el servidor" }, 500);
  }
});
