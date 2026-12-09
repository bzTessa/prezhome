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

Deno.test("días de comedor", () => {
  const line = homePersonLine(
    { birth_date: "2019-07-01", school: { canteen: [1, 2, 3, 4, 5] } },
    now,
  );
  assertStringIncludes(line, "comedor del cole de lunes a viernes");
  assertStringIncludes(
    homePersonLine({ kind: "child", school: { canteen: [2, 4] } }, now),
    "los martes, jueves",
  );
  // De vacaciones no se dice.
  assertEquals(
    homePersonLine(
      { kind: "child", school: { canteen: [1], holidays_until: "2026-12-20" } },
      now,
    ).includes("comedor"),
    false,
  );
});
