import { recipeLocale, recipeLocaleLine } from "../_shared/recipe_locale.ts";

// "Adaptar receta": cambia una receta que ya existe (lo que falta en casa,
// una dieta, menos picante...) y dice qué ha cambiado.
const ADAPT_GOALS: Record<string, string> = {
  vegetarian: "vegetariana (sin carne ni pescado)",
  vegan: "vegana (nada de origen animal)",
  gluten_free: "sin gluten",
  lactose_free: "sin lactosa",
  lighter: "más ligera (menos calorías y grasa, que siga llenando)",
  more_protein: "con más proteína",
  less_spicy: "menos picante",
  quicker: "más rápida de hacer",
  kids: "para niños pequeños (sin picante ni alcohol, sabores suaves)",
  cheaper: "más barata",
};

function strList(v: unknown, max: number): string[] {
  return Array.isArray(v)
    ? v.map((x) => (x ?? "").toString().trim()).filter((x) => x).slice(0, max)
    : [];
}

export function buildAdaptPrompt(
  body: Record<string, unknown>,
  loc = recipeLocale({}),
): string | null {
  const r = (body.recipe ?? {}) as Record<string, unknown>;
  const title = (r.title ?? "").toString().trim();
  if (!title) return null;
  const ings = Array.isArray(r.ingredients) ? r.ingredients.slice(0, 60) : [];
  const ingText = ings
    .map((i: any) =>
      `- ${[i?.quantity ?? "", i?.unit ?? "", i?.name ?? ""].join(" ").trim()}`
    )
    .join("\n");
  const goals = strList(body.goals, 10)
    .map((g) => ADAPT_GOALS[g])
    .filter((g) => g);
  const missing = strList(body.missing, 30);
  const pantry = strList(body.pantry, 150);
  const allergies = strList(body.allergies, 20);
  const note = (body.note ?? "").toString().trim().slice(0, 300);
  if (!goals.length && !missing.length && !note) return null;

  const asks = [
    ...goals.map((g) => `- Que sea ${g}.`),
    ...(missing.length
      ? [`- En casa NO tienen: ${missing.join("; ")}. Cámbialos por algo de
  casa que haga el mismo papel. Quita uno solo si el plato queda igual de bueno
  sin él. Si da sabor o hace falta (ajo, cebolla, lo que liga) y no hay
  sustituto en casa, déjalo en la receta y dilo en "note" para comprarlo.`]
      : []),
    ...(note ? [`- Petición de la persona: """${note}"""`] : []),
  ].join("\n");

  return `Eres un cocinero experto. Adapta esta receta con los MÍNIMOS cambios
necesarios para cumplir lo que se pide. Conserva el plato, las raciones y el
estilo; no cambies lo que no haga falta.

Receta original: ${title} (${r.servings ?? 1} raciones)
Ingredientes:
${ingText}
Pasos:
${(r.instructions ?? "").toString().slice(0, 4000)}

Qué hay que cambiar:
${asks}
${pantry.length ? `\nLo que hay en casa (si sirve, usa esto para sustituir antes que comprar otra cosa): ${pantry.join("; ")}.\n` : ""}${allergies.length ? `\nALERGIAS en casa (restricción DURA, nunca las uses): ${allergies.join("; ")}.\n` : ""}
Todo lo que usan los pasos (también sal o aceite) va en los ingredientes.

Responde SOLO con JSON válido (sin markdown):
{
  "title": string,            // el mismo título si el plato sigue siendo el mismo; si no, uno nuevo corto
  "same_look": boolean,       // true si el plato terminado se ve casi igual que el original
  "servings": number,
  "prep_minutes": number,
  "cook_minutes": number,
  "calories_per_serving": number,
  "protein_grams": number,
  "carbs_grams": number,
  "fat_grams": number,
  "ingredients": [ { "name": string, "quantity": number o null, "unit": string } ],
  "instructions": string,     // un paso por línea, "1. ", "2. "...
  "changes": [ { "from": string, "to": string, "why": string } ],
  "note": string              // si algo no se pudo cumplir, dilo en una frase; si no, ""
}

En "changes" pon solo lo que cambia, en frases muy cortas: "from" es lo que
había ("" si se añade algo), "to" lo que se pone ("" si se quita) y "why" el
motivo en pocas palabras (p. ej. "lo tienes en casa", "sin gluten"). Mismas
reglas de medidas que una receta normal: gramos para sólidos, ml para líquidos,
unidades para lo contable, cucharadita/al gusto solo para especias.
${recipeLocaleLine(loc)}`;
}
