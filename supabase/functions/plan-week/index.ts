// ============================================================================
// PrezHome · Edge Function: plan-week
// ============================================================================
// "Hazme una semana equilibrada": la IA propone las comidas de una semana con
// recetas NUEVAS (no depende de las guardadas), equilibradas para la gente que
// vive en casa: edad, sexo, objetivo y calorías de cada perfil, dietas,
// alergias (restricción dura) y lo que no gusta. Devuelve recetas completas y
// en qué día y comida va cada una. Cuenta como un uso de "recipes".
// ============================================================================

import { createClient } from "jsr:@supabase/supabase-js@2";
import { aiLimitMessage, serveAi } from "../_shared/ai_limit.ts";
import { recipeLocale, recipeLocaleLine } from "../_shared/recipe_locale.ts";
import { pantryLimit, themeLine } from "./themes.ts";
import { homePersonLine } from "./people.ts";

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
      .filter((n: string) =>
        !/embedding|aqa|tts|image|live|audio|robotics|computer-use/.test(n)
      );
    models.sort((a, b) => {
      const fa = a.includes("flash") ? 0 : 1;
      const fb = b.includes("flash") ? 0 : 1;
      if (fa !== fb) return fa - fb;
      return b.localeCompare(a);
    });
    return models;
  } catch (_e) {
    return [];
  }
}

const ACTIVITY: Record<string, number> = {
  sedentary: 1.2,
  light: 1.375,
  moderate: 1.55,
  active: 1.725,
  very_active: 1.9,
};

const GOALS: Record<string, string> = {
  lose: "perder peso",
  gain: "ganar masa",
  maintain: "mantener",
};

const MEALS: Record<string, string> = {
  breakfast: "desayuno",
  lunch: "comida",
  snack: "merienda",
  dinner: "cena",
};

/// Una línea por persona con lo que sabemos de ella (sin nombres).
function personLine(p: Record<string, any>, now = new Date()): string {
  const parts: string[] = [];
  let age: number | null = null;
  if (p.birth_date) {
    const b = new Date(p.birth_date);
    age = now.getFullYear() - b.getFullYear() -
      (now < new Date(now.getFullYear(), b.getMonth(), b.getDate()) ? 1 : 0);
    parts.push(`${age} años`);
  }
  if (p.sex === "male") parts.push("hombre");
  if (p.sex === "female") parts.push("mujer");
  const goal = GOALS[p.goal as string];
  if (goal) parts.push(`objetivo: ${goal}`);
  const w = Number(p.weight_kg), h = Number(p.height_cm);
  if (age != null && w > 0 && h > 0) {
    const base = 10 * w + 6.25 * h - 5 * age + (p.sex === "male" ? 5 : -161);
    const tdee = base * (ACTIVITY[p.activity_level as string] ?? 1.55);
    const kcal = Math.round(
      tdee * (p.goal === "lose" ? 0.85 : p.goal === "gain" ? 1.1 : 1),
    );
    parts.push(`unas ${kcal} kcal al día`);
  }
  if (p.diet) parts.push(`dieta: ${p.diet}`);
  const list = (v: unknown) =>
    Array.isArray(v) ? (v as string[]).filter((s) => s && s.trim()) : [];
  const allergies = list(p.allergies);
  if (allergies.length) parts.push(`ALERGIAS: ${allergies.join(", ")}`);
  const disliked = list(p.disliked);
  if (disliked.length) parts.push(`no le gusta: ${disliked.join(", ")}`);
  return parts.length ? parts.join("; ") : "adulto sin datos";
}

function buildPrompt(p: Record<string, unknown>, people: string[]): string {
  const loc = recipeLocale(p);
  const meals = (Array.isArray(p.meals) ? p.meals as string[] : ["lunch", "dinner"])
    .filter((m) => MEALS[m]);
  const appliances = Array.isArray(p.appliances)
    ? (p.appliances as string[]).join(", ")
    : "";
  const cookTime = (p.cook_time ?? "").toString().trim();
  const avoid = Array.isArray(p.avoid)
    ? (p.avoid as string[]).filter((s) => s && s.trim()).slice(0, 40)
    : [];
  const pantry = Array.isArray(p.pantry)
    ? (p.pantry as string[]).filter((s) => s && s.trim()).slice(
      0,
      pantryLimit(p.theme),
    )
    : [];
  const mealsText = meals.map((m) => `${MEALS[m]} ("${m}")`).join(", ");
  const slots = meals.length * 7;

  return `Eres nutricionista y cocinero. Planifica UNA SEMANA de comidas caseras
(7 días, lunes = 1) para este hogar. Comidas a planificar cada día:
${mealsText}. En total ${slots} huecos.

Quién come en casa (${people.length} persona(s)):
${people.map((l, i) => `- Persona ${i + 1}: ${l}`).join("\n")}

Reglas de equilibrio (pauta mediterránea):
- Entre comidas y cenas de la semana: legumbre 3-4 veces, pescado 3 (1-2
  azul), huevo 2-3, carne como mucho 3 (preferible blanca, roja como mucho 1).
- Verdura u hortaliza en TODAS las comidas y cenas (de guarnición o en el
  plato); fruta o lácteo en desayunos y meriendas si se planifican.
- Cereales y patata a diario, mejor integrales a menudo. Cenas más ligeras.
- No repitas el mismo grupo principal en comida y cena del mismo día.
- Las calorías por ración deben encajar con las necesidades de la gente de
  casa (reparte las del día entre las comidas). Las ALERGIAS son una
  restricción DURA para todos los platos; evita lo que no gusta.
- Electrodomésticos: ${appliances || "cocina normal"}.${cookTime ? `\n- Tiempo de cocina preferido: ${cookTime}.` : ""}${themeLine(p.theme)}
- Para cocinar menos, usa entre ${Math.ceil(slots * 0.55)} y ${slots} recetas
  distintas: una receta puede salir en dos huecos (sobras del día siguiente o
  doble ración), nunca más de dos veces.${avoid.length ? `\n- Son recetas NUEVAS: no repitas estas que el hogar ya tiene: ${avoid.join("; ")}.` : ""}${pantry.length ? `\n- Aprovecha si encaja lo que hay en casa (los primeros caducan antes): ${pantry.join("; ")}.` : ""}

Responde SOLO con JSON válido (sin markdown):
{
  "recipes": [
    {
      "key": "r1",
      "title": string,
      "photo_query_en": string,
      "description": string,
      "meal_types": string[],  // de "breakfast","lunch","dinner","snack"
      "servings": number,      // raciones para ${people.length} persona(s)
      "prep_minutes": number,
      "cook_minutes": number,
      "freezable": boolean,
      "calories_per_serving": number,
      "protein_grams": number,
      "carbs_grams": number,
      "fat_grams": number,
      "ingredients": [ { "name": string, "quantity": number o null, "unit": string } ],
      "instructions": string
    }
  ],
  "plan": [ { "day": 1, "meal_type": "lunch", "recipe": "r1" } ],
  "summary": string   // 1-2 frases: por qué la semana está equilibrada (y encaja con el tema, si lo hay)
}

"plan" debe cubrir los ${slots} huecos. Macros y calorías POR RACIÓN.
Ingredientes en "g" para sólidos, "ml" para líquidos, "unidad" para lo
contable (huevos, cebolla, limón, lata) y "cucharada"/"cucharadita"/"pizca"/
"al gusto" (quantity null) solo para especias y condimentos. Nombres
genéricos, sin marcas. En "instructions" un paso por línea, numerados,
separados por \\n.

${recipeLocaleLine(loc)}`;
}

serveAi("recipes", async (req, useCredit) => {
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
    const { data: profile } = await admin
      .from("profiles")
      .select("home_id")
      .eq("id", userData.user.id)
      .maybeSingle();
    if (!profile?.home_id) {
      return json({ error: "El usuario no pertenece a ningún hogar" }, 400);
    }
    const homeId = profile.home_id as string;

    // Perfiles del hogar (con cuenta) y personas sin cuenta (solo nombre).
    const { data: profiles } = await admin
      .from("profiles")
      .select(
        "sex, birth_date, height_cm, weight_kg, activity_level, goal, diet, allergies, disliked",
      )
      .eq("home_id", homeId);
    const { data: extra } = await admin
      .from("home_people")
      .select("kind, birth_date, school")
      .eq("home_id", homeId)
      .limit(8);
    const people = [
      ...(profiles ?? []).map((p) => personLine(p)),
      ...(extra ?? []).map((p) => homePersonLine(p)),
    ];
    if (people.length === 0) people.push("adulto sin datos");

    const credit = await useCredit(admin, homeId);
    if (credit === "error") {
      return json({ error: "No se pudo verificar el límite de uso" }, 500);
    }
    if (credit === "limit") return json({ error: aiLimitMessage() }, 429);

    const body = await req.json().catch(() => ({}));
    const models = await pickModels(geminiKey);
    if (models.length === 0) {
      return json({ error: "No hay modelos de Gemini disponibles." }, 502);
    }
    const requestBody = JSON.stringify({
      contents: [{ parts: [{ text: buildPrompt(body, people) }] }],
      generationConfig: { responseMimeType: "application/json" },
    });

    let geminiData: any;
    let lastError = "";
    // Prueba modelos hasta que uno conteste: un 429 (cupo de ese modelo)
    // vuelve enseguida, así que hay tiempo para el siguiente.
    const started = Date.now();
    for (const model of models) {
      const left = 130_000 - (Date.now() - started);
      if (left < 30_000) break;
      const ctrl = new AbortController();
      const timer = setTimeout(() => ctrl.abort(), Math.min(100_000, left));
      try {
        const res = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/${model}:generateContent?key=${geminiKey}`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: requestBody,
            signal: ctrl.signal,
          },
        );
        if (res.ok) {
          geminiData = await res.json();
          break;
        }
        lastError = `${model}: HTTP ${res.status}`;
        console.error("plan-week", lastError);
        if (res.status === 401 || res.status === 403) break;
      } catch (e) {
        lastError = `${model}: ${e}`;
        break; // Sin tiempo para otro modelo.
      } finally {
        clearTimeout(timer);
      }
    }
    if (geminiData === undefined) {
      return json({ error: `Error del servicio -> ${lastError.substring(0, 200)}` }, 502);
    }
    const text: string | undefined =
      geminiData?.candidates?.[0]?.content?.parts?.[0]?.text;
    if (!text) return json({ error: "No se recibió el plan" }, 502);
    try {
      const parsed = JSON.parse(text);
      return json({ ...parsed, people: people.length });
    } catch (_e) {
      return json({ error: "Respuesta con un formato inesperado" }, 502);
    }
  } catch (e) {
    console.error(e);
    return json({ error: "Error inesperado en el servidor" }, 500);
  }
});
