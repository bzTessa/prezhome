import { assert, assertEquals } from "jsr:@std/assert@1";
import { pantryLimit, themeLine } from "./themes.ts";

Deno.test("solo temas conocidos", () => {
  assertEquals(themeLine(undefined), "");
  assertEquals(themeLine("cualquier cosa"), "");
  assert(themeLine("quick").includes("30 minutos"));
});

Deno.test("con lo de casa manda más despensa", () => {
  assertEquals(pantryLimit("pantry"), 80);
  assertEquals(pantryLimit("cheap"), 25);
});
