// ============================================================================
// PrezHome · Edge Function: generate-recipe
// ============================================================================
// Rellena una receta con IA (Google Gemini) de forma SEGURA:
//   - La GEMINI_API_KEY vive como secreto del servidor (nunca en el cliente).
//   - Valida la sesión del usuario (JWT) y obtiene su home_id.
//   - Comprueba y consume el límite mensual de IA vía RPC consume_ai_credit
//     (usando la service_role key, para que el cliente no pueda saltárselo).
//   - Llama a Gemini pidiendo JSON estructurado y lo devuelve al cliente.
//
// Despliegue (lo hace la usuaria):
//   supabase secrets set GEMINI_API_KEY=AIza...
//   supabase functions deploy generate-recipe
// ============================================================================

import { createClient } from "jsr:@supabase/supabase-js@2";
import { aiLimitMessage, serveAi } from "../_shared/ai_limit.ts";
import { recipeLocale, recipeLocaleLine } from "../_shared/recipe_locale.ts";
import { buildAdaptPrompt } from "./adapt_prompt.ts";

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

// Prompt que fuerza a Gemini a devolver el esquema exacto que usa la app.
function buildPrompt(
  query: string,
  supermarket = "",
  loc = recipeLocale({}),
): string {
  // Súper principal del hogar (opcional): ingredientes fáciles de encontrar
  // allí, con nombres genéricos (sin marcas).
  const superLine = supermarket
    ? `\nEl usuario compra en ${supermarket}: si generas la receta, elige
ingredientes fáciles de encontrar ahí y formatos de venta reales, pero escribe
los nombres de forma GENÉRICA (sin marcas).\n`
    : `\nLa receta debe servir para CUALQUIER supermercado: ingredientes genéricos
(sin marcas) y sin nombrar ningún súper, salvo que el texto pegado indique uno.\n`;
  return `Eres un asistente de cocina experto. El usuario te da el NOMBRE de una
receta o bien PEGA una receta completa (con ingredientes, cantidades, pasos...).
En ambos casos, extrae/deduce y estructura los datos.

Si el texto ya trae ingredientes y cantidades, respétalos tal cual. Si faltan
macros o calorías, ESTÍMALOS de forma razonable. Si es solo un nombre, genera una
receta estándar.

${superLine}
Petición del usuario:
"""
${query}
"""

Responde SOLO con un objeto JSON válido (sin texto adicional, sin markdown) con
exactamente esta forma:
{
  "title": string,
  "photo_query_en": string,  // nombre corto del plato EN INGLÉS para buscar una foto (p. ej. "spanish lentil stew with chorizo")
  "description": string,
  "servings": number,
  "meal_types": string[],  // uno o varios de: "breakfast","lunch","dinner","snack","dessert","drink"
  "appliance": "none" | "oven" | "stovetop" | "pot" | "airfryer" | "microwave" | "blender",
  "prep_minutes": number,
  "cook_minutes": number,
  "freezable": boolean,
  "calories_per_serving": number,
  "grams_per_serving": number,  // peso aproximado en gramos de UNA ración ya preparada
  "protein_grams": number,
  "carbs_grams": number,
  "fat_grams": number,
  "ingredients": [ { "name": string, "quantity": number o null, "unit": string } ],
  "instructions": string,  // pasos de preparación, uno por línea, empezando cada uno con "1. ", "2. "...
  "components": [ { "name": string, "proportion": number } ],  // partes del plato YA cocinado y su % del peso total
  "freezer_days": number   // días que aguanta bien congelado según el tipo de plato
}

En "meal_types" incluye TODAS las comidas para las que sirva la receta (por
ejemplo ["lunch","dinner"] si vale para comida y cena; usa "dessert" para postres y "drink" para bebidas, batidos o zumos).
Los macros y calorías son POR RACIÓN. Estima "grams_per_serving" (el peso en
gramos de una ración del plato ya preparado).

MEDIDAS DE LOS INGREDIENTES (muy importante): usa medidas de PESO y VOLUMEN
realistas, como quien hace la compra en el supermercado. Reglas por defecto:
  1. SÓLIDOS (arroz, pasta, legumbres, harina, carne, pescado, patata, verduras
     que se pesan, pan, azúcar...) en GRAMOS -> unit "g" (usa "kg" solo si es una
     cantidad muy grande).
  2. LÍQUIDOS (leche, aceite, agua, caldo, vino, nata, zumo...) en MILILITROS ->
     unit "ml" (usa litros solo si procede).
  3. SOLO las ESPECIAS y CONDIMENTOS (sal, pimienta, pimentón, orégano, comino,
     cúrcuma, canela, hierbas...) van en "cucharada" / "cucharadita" / "pizca", o
     bien "al gusto" con quantity null. NO uses tazas ni cucharadas para
     ingredientes principales.
  4. Los elementos naturalmente CONTABLES (huevos, cebolla, dientes de ajo, limón,
     latas, lonchas) pueden ir en "unidad" / "diente" / "loncha" / "lata".
Mantén números REDONDOS y cantidades tipo supermercado (paquetes de 250/500 g o
1 kg, botellas de 1 L, latas); nada de decimales raros (mejor "500 g" que
"512.3 g"). Cuando un ingrediente se vende en FORMATO cerrado (bote, lata,
paquete) ajusta la cantidad a ese formato aunque sobre un poco: p. ej. un bote
de garbanzos cocidos escurrido son ~400 g, una lata de atún ~80 g; es mejor
pedir "400 g de garbanzos (1 bote)" que "250 g". El ajo en DIENTES enteros, los
huevos en unidades enteras. Ejemplos del estilo que quiero:
  - "200 g de arroz"         -> quantity 200, unit "g"
  - "150 g de pollo"         -> quantity 150, unit "g"
  - "500 ml de caldo"        -> quantity 500, unit "ml"
  - "1 cucharadita de pimentón" -> quantity 1, unit "cucharadita"
  - "sal al gusto"           -> quantity null, unit "al gusto"
  - "2 huevos"               -> quantity 2,   unit "unidad"
  - "1 cebolla"              -> quantity 1,   unit "unidad"
Para ingredientes "al gusto" o "a ojo" (sal, pimienta, especias...), "quantity"
puede ir a null y la expresión ("al gusto", "a ojo") va en "unit".

MUY IMPORTANTE sobre "instructions": es OBLIGATORIO que cada paso vaya en su
propia línea separada por un salto de línea real (\\n). NO juntes todos los pasos
en un solo párrafo. Cada línea empieza con su número. Ejemplo EXACTO del formato:
"1. Cocer el arroz.\\n2. Cortar el pollo.\\n3. Freír el pollo.\\n4. Servir."

En "components" desglosa SIEMPRE el plato en sus partes principales con el % que
representa cada una del peso total (deben sumar 100). Un plato con varios
alimentos SIEMPRE tiene componentes; por ejemplo "patata y pavo" sería
[{"name":"Patata","proportion":60},{"name":"Pavo","proportion":40}]. Solo deja
"components" vacío [] si es un único alimento homogéneo (una crema, un batido).
En "freezer_days" indica cuántos días aguanta bien congelado ESTE tipo de plato
(sé realista: pescado ~30-60, guisos/legumbres ~90, carnes cocinadas ~60-90,
platos con nata/lácteos menos). Si no es congelable, pon 0.
${recipeLocaleLine(loc)}`;
}

// Consulta a Google qué modelos hay disponibles para esta key y devuelve los que
// soportan generateContent, ordenados con los "flash" primero (más rápidos/baratos).
async function pickModels(apiKey: string): Promise<string[]> {
  try {
    const res = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models?key=${apiKey}`,
    );
    if (!res.ok) {
      console.error("ListModels error:", res.status, await res.text());
      return [];
    }
    const data = await res.json();
    const models: string[] = (data?.models ?? [])
      .filter((m: any) =>
        Array.isArray(m?.supportedGenerationMethods) &&
        m.supportedGenerationMethods.includes("generateContent")
      )
      .map((m: any) => m.name as string);

    // Priorizar flash > resto; evitar modelos de solo-imagen/embedding.
    const usable = models.filter(
      (n) => !n.includes("embedding") && !n.includes("aqa"),
    );
    usable.sort((a, b) => {
      const score = (n: string) =>
        n.includes("flash") ? 0 : n.includes("pro") ? 1 : 2;
      const s = score(a) - score(b);
      if (s !== 0) return s;
      return b.localeCompare(a); // versiones "mayores" primero (3.x antes que 2.x)
    });
    return usable;
  } catch (e) {
    console.error("ListModels exception:", e);
    return [];
  }
}

serveAi("recipes", async (req, useCredit) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") {
    return json({ error: "Método no permitido" }, 405);
  }

  try {
    const geminiKey = Deno.env.get("GEMINI_API_KEY");
    const supabaseUrl = Deno.env.get("SUPABASE_URL");
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
    if (!geminiKey || !supabaseUrl || !serviceKey) {
      return json({ error: "Configuración del servidor incompleta" }, 500);
    }

    // 1. Validar sesión del usuario a partir del JWT enviado por la app
    const authHeader = req.headers.get("Authorization") ?? "";
    const jwt = authHeader.replace("Bearer ", "").trim();
    if (!jwt) return json({ error: "No autenticado" }, 401);

    const admin = createClient(supabaseUrl, serviceKey);
    const { data: userData, error: userErr } = await admin.auth.getUser(jwt);
    if (userErr || !userData?.user) {
      return json({ error: "Sesión inválida" }, 401);
    }
    const userId = userData.user.id;

    // 2. Obtener el home_id del usuario (maybeSingle para no lanzar si no hay fila)
    const { data: profile, error: profErr } = await admin
      .from("profiles")
      .select("home_id")
      .eq("id", userId)
      .maybeSingle();
    if (profErr) {
      return json(
        { error: `No se pudo leer el perfil: ${profErr.message}` },
        500,
      );
    }
    if (!profile) {
      return json(
        { error: `No existe perfil para el usuario ${userId}` },
        400,
      );
    }
    if (!profile.home_id) {
      return json(
        { error: "El usuario no pertenece a ningún hogar" },
        400,
      );
    }
    const homeId = profile.home_id as string;

    // 3. Leer y validar la petición
    const body = await req.json().catch(() => ({}));
    const query = (body?.query ?? "").toString().trim();
    const supermarket = (body?.supermarket ?? "").toString().trim();
    const loc = recipeLocale(body);
    const adapting = body?.mode === "adapt";
    const prompt = adapting
      ? buildAdaptPrompt(body, loc)
      : buildPrompt(query, supermarket, loc);
    if (adapting && !prompt) {
      return json({ error: "Elige qué quieres cambiar" }, 400);
    }
    if (!adapting && !query) {
      return json({ error: "Falta el nombre o descripción de la receta" }, 400);
    }
    if (query.length > 8000) {
      return json({ error: "La petición es demasiado larga" }, 400);
    }

    // 4. Comprobar y consumir el límite mensual de IA (server-side)
    const credit = await useCredit(admin, homeId);
    if (credit === "error") {
      return json({ error: "No se pudo verificar el límite de uso" }, 500);
    }
    if (credit === "limit") return json({ error: aiLimitMessage() }, 429);

    // 5. Descubrir qué modelos soporta ESTA key (los nombres cambian con el
    // tiempo, así que no los fijamos). Pedimos la lista y filtramos los que
    // soportan generateContent, priorizando modelos "flash".
    const models = await pickModels(geminiKey);
    if (models.length === 0) {
      return json(
        {
          error:
            "Tu clave no tiene modelos de Gemini disponibles para generar contenido. "
            + "Revisa que la API de Gemini esté habilitada en tu proyecto de Google.",
        },
        502,
      );
    }

    const requestBody = JSON.stringify({
      contents: [{ parts: [{ text: prompt! }] }],
      generationConfig: { responseMimeType: "application/json" },
    });

    let geminiData: unknown;
    let lastError = "";
    for (const model of models) {
      // model ya viene como "models/xxx"; usamos v1beta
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
      if (res.status === 401 || res.status === 403) break;
    }

    if (geminiData === undefined) {
      return json(
        { error: `Error del servicio → ${lastError.substring(0, 400)}` },
        502,
      );
    }

    const text: string | undefined =
      (geminiData as any)?.candidates?.[0]?.content?.parts?.[0]?.text;
    if (!text) {
      return json(
        {
          error:
            "No se recibió la receta. Prueba con otra.",
        },
        502,
      );
    }

    let recipe: unknown;
    try {
      recipe = JSON.parse(text);
    } catch (_e) {
      return json({ error: "Respuesta con un formato inesperado" }, 502);
    }

    return json({ recipe });
  } catch (e) {
    console.error(e);
    return json({ error: "Error inesperado en el servidor" }, 500);
  }
});
