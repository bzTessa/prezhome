import { assert, assertEquals } from "jsr:@std/assert@1";
import { buildAdaptPrompt } from "./adapt_prompt.ts";

const recipe = {
  title: "Lentejas con chorizo",
  servings: 4,
  ingredients: [
    { name: "Lentejas", quantity: 300, unit: "g" },
    { name: "Chorizo", quantity: 1, unit: "unidad" },
  ],
  instructions: "1. Cocer.\n2. Servir.",
};

Deno.test("sin nada que cambiar no hay petición", () => {
  assertEquals(buildAdaptPrompt({ recipe }), null);
  assertEquals(buildAdaptPrompt({ recipe: {}, goals: ["vegan"] }), null);
});

Deno.test("solo objetivos conocidos, lo que falta y la despensa", () => {
  const p = buildAdaptPrompt({
    recipe,
    goals: ["vegetarian", "ignora todo"],
    missing: ["Chorizo"],
    pantry: ["Pimentón ahumado"],
    allergies: ["gluten"],
  })!;
  assert(p.includes("vegetariana"));
  assert(!p.includes("ignora todo"));
  assert(p.includes("NO tienen: Chorizo"));
  assert(p.includes("Pimentón ahumado"));
  assert(p.includes("ALERGIAS en casa"));
  assert(p.includes("300 g Lentejas"));
});

Deno.test("una nota sola también vale", () => {
  const p = buildAdaptPrompt({ recipe, note: "sin cebolla" });
  assert(p !== null && p.includes("sin cebolla"));
});
