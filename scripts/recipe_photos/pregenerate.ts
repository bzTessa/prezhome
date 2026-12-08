// Pre-genera con Gemini Image las fotos de los platos más comunes y las deja
// en la caché compartida (bucket recipe-photos + tabla recipe_photo_cache).
// Así las recetas típicas tienen foto al instante, sin gastar cupo de nadie.
//
// Orden: recetas iniciales de la app (starter_recipes.dart), platos típicos de
// platos.json y, si se pide, los títulos que más hogares repiten (3 o más).
// Se salta lo que ya tiene foto en la caché, así que se puede repetir.
//
// Sin --run solo enseña la lista y el coste estimado (no gasta nada).
//
//   deno run -A scripts/recipe_photos/pregenerate.ts [--run] [--max 250]
//     [--popular] [--model gemini-2.5-flash-image]
//     [--replace "Tortilla de patatas,Otro plato"]
//
// --replace quita de la caché (y del bucket) la foto de esos platos y la
// vuelve a hacer, primero de todo. Para rehacer una foto que salió mal.
//
// Variables: SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, GEMINI_API_KEY.
// En GitHub: Actions > «Pre-generar fotos de platos» (manual).

import { createClient } from "jsr:@supabase/supabase-js@2";
import { parseArgs } from "jsr:@std/cli@1/parse-args";
import {
  createDishPhoto,
  DEFAULT_IMAGE_MODEL,
  findCachedPhoto,
  PHOTO_BUCKET,
} from "../../supabase/functions/recipe-photo/ai_photo.ts";
import { normalizeDishTitle } from "../../supabase/functions/recipe-photo/cache_match.ts";

// Precio por imagen (dólares, diciembre de 2026, ai.google.dev/pricing).
const PRICE: Record<string, number> = {
  "gemini-2.5-flash-image": 0.039,
  "gemini-3.1-flash-image": 0.067,
  "gemini-3-pro-image": 0.134,
};

interface Dish {
  title: string;
  ingredients: string[];
  from: string;
}

const here = new URL(".", import.meta.url);

/// Título e ingredientes de cada receta de starter_recipes.dart.
export function parseStarter(dart: string): Dish[] {
  const out: Dish[] = [];
  for (const block of dart.split("StarterRecipe(").slice(2)) {
    const title = block.match(/title:\s*'((?:[^'\\]|\\.)*)'/)?.[1];
    if (!title) continue;
    const ingBlock = block.split("ingredients:")[1]?.split("steps:")[0] ?? "";
    const ingredients = [...ingBlock.matchAll(/\(\s*'((?:[^'\\]|\\.)*)'/g)]
      .map((m) => m[1]);
    out.push({
      title: title.replaceAll("\\'", "'"),
      ingredients,
      from: "inicial",
    });
  }
  return out;
}

async function popularTitles(
  // deno-lint-ignore no-explicit-any
  admin: any,
): Promise<Dish[]> {
  // Solo títulos que tienen 3 o más hogares: así no sale nada personal
  // («Tarta del cumple de Lucía») y es un plato de verdad común.
  const homes = new Map<string, { title: string; homes: Set<string> }>();
  for (let from = 0;; from += 1000) {
    const { data, error } = await admin
      .from("recipes")
      .select("title, home_id")
      .range(from, from + 999);
    if (error) throw new Error(`recipes: ${error.message}`);
    for (const r of data ?? []) {
      const norm = normalizeDishTitle(String(r.title ?? ""));
      if (!norm) continue;
      const e = homes.get(norm) ?? { title: r.title, homes: new Set() };
      e.homes.add(String(r.home_id));
      homes.set(norm, e);
    }
    if ((data ?? []).length < 1000) break;
  }
  return [...homes.values()]
    .filter((e) => e.homes.size >= 3)
    .sort((a, b) => b.homes.size - a.homes.size)
    .map((e) => ({ title: e.title, ingredients: [], from: "popular" }));
}

async function main() {
  const args = parseArgs(Deno.args, {
    boolean: ["run", "popular"],
    string: ["max", "model", "replace"],
    default: { max: "250", model: DEFAULT_IMAGE_MODEL },
  });
  const max = Math.max(1, Number(args.max) || 250);
  const model = String(args.model);
  const url = Deno.env.get("SUPABASE_URL");
  const key = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  const gemini = Deno.env.get("GEMINI_API_KEY");
  if (!url || !key) {
    throw new Error("Faltan SUPABASE_URL y SUPABASE_SERVICE_ROLE_KEY");
  }
  const admin = createClient(url, key, { auth: { persistSession: false } });

  const starter = parseStarter(
    await Deno.readTextFile(
      new URL("../../apps/prezhome/lib/data/starter_recipes.dart", here),
    ),
  );
  const typical: Dish[] = (JSON.parse(
    await Deno.readTextFile(new URL("platos.json", here)),
  ) as string[]).map((title) => ({ title, ingredients: [], from: "típico" }));
  const popular = args.popular ? await popularTitles(admin) : [];
  const replace: Dish[] = String(args.replace ?? "")
    .split(",")
    .map((t) => t.trim())
    .filter(Boolean)
    .map((title) => ({ title, ingredients: [], from: "rehacer" }));

  // Sin repetir platos y sin los que ya tienen foto en la caché.
  const seen = new Set<string>();
  const todo: Dish[] = [];
  let cached = 0;
  // Las de --replace van primero; sus datos (ingredientes) los da la lista.
  const known = new Map(
    [...starter, ...typical].map((d) => [normalizeDishTitle(d.title), d]),
  );
  const redo = new Set(replace.map((d) => normalizeDishTitle(d.title)));
  for (const d of [...replace, ...starter, ...typical, ...popular]) {
    const norm = normalizeDishTitle(d.title);
    if (!norm || seen.has(norm)) continue;
    seen.add(norm);
    if (redo.has(norm)) {
      todo.push({ ...(known.get(norm) ?? d), from: "rehacer" });
      continue;
    }
    if (await findCachedPhoto(admin, d.title)) {
      cached++;
      continue;
    }
    todo.push(d);
    if (todo.length >= max) break;
  }

  const price = PRICE[model] ?? PRICE[DEFAULT_IMAGE_MODEL];
  console.log(`Ya con foto en la caché: ${cached}`);
  console.log(`Por generar: ${todo.length} con ${model}`);
  console.log(
    `Coste estimado: ${(todo.length * price).toFixed(2)} $ ` +
      `(${price} $ por foto, sin contar reintentos)`,
  );
  for (const d of todo) console.log(`  [${d.from}] ${d.title}`);
  if (!args.run) {
    console.log("\nSolo lista. Para generarlas, vuelve a lanzarlo con --run.");
    return;
  }
  if (!gemini) throw new Error("Falta GEMINI_API_KEY");

  // Quita las fotos que se rehacen (fila de la caché y fichero).
  for (const norm of redo) {
    const { data, error } = await admin
      .from("recipe_photo_cache")
      .delete()
      .eq("normalized_title", norm)
      .select("image_url");
    if (error) throw new Error(`borrar ${norm}: ${error.message}`);
    const paths = (data ?? []).map((r: { image_url: string }) =>
      r.image_url.split(`/${PHOTO_BUCKET}/`)[1]
    ).filter(Boolean);
    if (paths.length) await admin.storage.from(PHOTO_BUCKET).remove(paths);
    console.log(`Quitada la foto anterior de «${norm}» (${paths.length})`);
  }

  let ok = 0;
  let failedInARow = 0;
  for (const [i, d] of todo.entries()) {
    let photo: string | null = null;
    try {
      photo = await createDishPhoto(
        admin,
        gemini,
        d.title,
        d.ingredients,
        model,
      );
    } catch (e) {
      console.error(`  error: ${e}`);
    }
    if (photo) {
      ok++;
      failedInARow = 0;
      console.log(`${i + 1}/${todo.length} ✓ ${d.title}`);
    } else {
      failedInARow++;
      console.log(`${i + 1}/${todo.length} ✗ ${d.title}`);
      // Varias seguidas: tope de gasto del mes o modelo caído. Se para.
      if (failedInARow >= 5) {
        console.error("5 fallos seguidos: paro (¿tope mensual de Gemini?).");
        break;
      }
    }
    await new Promise((r) => setTimeout(r, 1500));
  }
  console.log(
    `\nHechas: ${ok}. Gasto aproximado: ${(ok * price).toFixed(2)} $.`,
  );
}

if (import.meta.main) await main();
