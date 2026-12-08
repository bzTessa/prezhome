import { assertEquals, assertStringIncludes } from "jsr:@std/assert@1";
import { homePersonLine } from "./people.ts";

const now = new Date(2026, 11, 8);

Deno.test("edad de niños y bebés", () => {
  assertStringIncludes(homePersonLine({ birth_date: "2021-03-01" }, now), "5 años");
  assertStringIncludes(homePersonLine({ birth_date: "2026-02-10" }, now), "bebé de 9 meses");
  assertEquals(homePersonLine({ birth_date: "1990-01-01" }, now), "36 años");
});

Deno.test("sin fecha, por tipo", () => {
  assertStringIncludes(homePersonLine({ kind: "child" }, now), "niño o niña");
  assertEquals(homePersonLine({ kind: "adult" }, now), "adulto sin datos");
  assertEquals(homePersonLine({}, now), "persona sin datos");
});
