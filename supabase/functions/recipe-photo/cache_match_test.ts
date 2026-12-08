import { assert, assertEquals } from "jsr:@std/assert@1";
import { normalizeDishTitle, sameDish } from "./cache_match.ts";

const same = (a: string, b: string) =>
  sameDish(normalizeDishTitle(a), normalizeDishTitle(b));

Deno.test("normaliza acentos, relleno y plurales", () => {
  assertEquals(
    normalizeDishTitle("Lentejas de la Abuela con Chorizo"),
    "lenteja chorizo",
  );
  assertEquals(normalizeDishTitle("Macarrones con tomate"), "macarron tomate");
  assertEquals(
    normalizeDishTitle("Tortilla de patatas (5 raciones)"),
    "tortilla patata",
  );
  assertEquals(normalizeDishTitle("Crema de calabacín"), "crema calabacin");
});

Deno.test("el mismo plato aunque cambie el título", () => {
  assert(same("Lentejas con chorizo", "Lentejas de la abuela con chorizo"));
  assert(same("Tortilla de patata", "Tortilla de patatas casera"));
  assert(same("Macarrones con tomate", "Macarrón con tomates"));
  assert(same("Gazpacho andaluz", "Gazpacho andaluz tradicional"));
});

Deno.test("platos distintos no comparten foto", () => {
  assert(!same("Pollo al horno", "Pollo al curry"));
  assert(!same("Lentejas con chorizo", "Lentejas"));
  assert(!same("Tortilla de patatas", "Tortilla de patatas con cebolla"));
  assert(!same("Abuela", "Casera"));
});
