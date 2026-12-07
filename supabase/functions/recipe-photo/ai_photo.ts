// Fotos de platos hechas con Gemini Image y su caché compartida
// (bucket recipe-photos + tabla recipe_photo_cache, migración 0121).
// Lo usan la función recipe-photo (botón «Generar foto con IA» y búsqueda
// normal) y scripts/pregenerate-recipe-photos.ts.

import type { SupabaseClient } from "jsr:@supabase/supabase-js@2";
import { Image } from "https://deno.land/x/imagescript@1.3.0/mod.ts";
import { geminiImage } from "../_shared/gemini_image.ts";
import { normalizeDishTitle, sameDish } from "./cache_match.ts";

export const PHOTO_BUCKET = "recipe-photos";

// Modelo de imagen por defecto: el más barato que da fotos buenas
// (0,039 $ por imagen en diciembre de 2026). Se cambia con el secreto
// GEMINI_IMAGE_MODEL; si deja de existir se usa otro de imagen.
export const DEFAULT_IMAGE_MODEL = "gemini-2.5-flash-image";

export function dishPhotoPrompt(title: string, ingredients: string[]): string {
  const ings = ingredients.slice(0, 12).join(", ");
  return `A realistic, appetizing close-up photograph of the homemade dish "${title}"` +
    (ings ? `, made with ${ings}` : "") +
    `. Cooked at home in Spain and served the way it is usually served at a ` +
    `Spanish home table (for example a tortilla on a flat plate, a stew in a ` +
    `deep bowl). The food fills most of the frame and is clearly the subject. ` +
    `Warm wooden kitchen table, soft natural window light, gentle shadows, ` +
    `slightly overhead angle, shallow depth of field. The food looks fresh, ` +
    `generous and inviting, true to how this dish really looks. No text, no ` +
    `labels, no logos, no brands or packaging, no people or hands. ` +
    `Landscape 4:3 composition.`;
}

// 800×600 en JPEG 76: unos 50–80 KB, se ve bien en la cabecera de la receta.
const OUT_W = 800;
const OUT_H = 600;

// Recorta al centro a 4:3 y reduce promediando píxeles (imagescript solo
// tiene «vecino más cercano», que deja dientes de sierra).
function fit(img: Image): Image {
  const ratio = OUT_W / OUT_H;
  let cw = img.width;
  let ch = img.height;
  if (cw / ch > ratio) cw = Math.round(ch * ratio);
  else ch = Math.round(cw / ratio);
  const src = img.crop(
    Math.floor((img.width - cw) / 2),
    Math.floor((img.height - ch) / 2),
    cw,
    ch,
  );
  if (cw <= OUT_W) return src;
  const out = new Image(OUT_W, OUT_H);
  const s = src.bitmap;
  const d = out.bitmap;
  const fx = cw / OUT_W;
  const fy = ch / OUT_H;
  for (let y = 0; y < OUT_H; y++) {
    const y0 = Math.floor(y * fy);
    const y1 = Math.max(y0 + 1, Math.min(ch, Math.floor((y + 1) * fy)));
    for (let x = 0; x < OUT_W; x++) {
      const x0 = Math.floor(x * fx);
      const x1 = Math.max(x0 + 1, Math.min(cw, Math.floor((x + 1) * fx)));
      let r = 0, g = 0, b = 0, n = 0;
      for (let yy = y0; yy < y1; yy++) {
        for (let xx = x0; xx < x1; xx++) {
          const i = (yy * cw + xx) * 4;
          r += s[i];
          g += s[i + 1];
          b += s[i + 2];
          n++;
        }
      }
      const o = (y * OUT_W + x) * 4;
      d[o] = r / n;
      d[o + 1] = g / n;
      d[o + 2] = b / n;
      d[o + 3] = 255;
    }
  }
  return out;
}

async function compress(raw: Uint8Array): Promise<Uint8Array> {
  return await fit(await Image.decode(raw)).encodeJPEG(76);
}

/// Foto guardada de un plato igual a [title] (sin las de [exclude]), o null.
/// Nunca lanza: sin caché se sigue con Unsplash/Pexels.
export async function findCachedPhoto(
  admin: SupabaseClient,
  title: string,
  exclude: Iterable<string> = [],
): Promise<string | null> {
  const norm = normalizeDishTitle(title);
  if (!norm) return null;
  try {
    const { data, error } = await admin.rpc("match_recipe_photos", {
      q: norm,
      exclude_urls: [...exclude],
    });
    if (error) {
      console.error("match_recipe_photos:", error.message);
      return null;
    }
    // deno-lint-ignore no-explicit-any
    const hit = (data ?? []).find((r: any) =>
      sameDish(String(r?.normalized_title ?? ""), norm)
    );
    return hit?.image_url ?? null;
  } catch (e) {
    console.error("findCachedPhoto:", e);
    return null;
  }
}

/// Genera la foto del plato, la sube a recipe-photos y la apunta en la caché.
/// Devuelve la URL pública, o null si Gemini no da imagen (sin clave, tope
/// mensual de gasto alcanzado, modelo caído...).
export async function createDishPhoto(
  admin: SupabaseClient,
  apiKey: string,
  title: string,
  ingredients: string[],
  model?: string,
): Promise<string | null> {
  const norm = normalizeDishTitle(title);
  if (!norm) return null;
  const raw = await geminiImage(
    apiKey,
    dishPhotoPrompt(title, ingredients),
    "4:3",
    model ?? DEFAULT_IMAGE_MODEL,
  );
  if (!raw) return null;
  const bytes = await compress(raw);
  const slug = norm.replaceAll(" ", "-").slice(0, 60);
  const path = `ai/${slug}-${Date.now().toString(36)}.jpg`;
  const { error: upErr } = await admin.storage
    .from(PHOTO_BUCKET)
    .upload(path, bytes, { contentType: "image/jpeg", upsert: false });
  if (upErr) {
    console.error("recipe-photos upload:", upErr.message);
    return null;
  }
  const url =
    admin.storage.from(PHOTO_BUCKET).getPublicUrl(path).data.publicUrl;
  const { error: dbErr } = await admin.from("recipe_photo_cache").insert({
    normalized_title: norm,
    title: title.trim().slice(0, 200),
    ingredients_text: ingredients.join(", ").slice(0, 500) || null,
    image_url: url,
  });
  // La foto ya está subida: se devuelve aunque no quede en la caché.
  if (dbErr) console.error("recipe_photo_cache insert:", dbErr.message);
  return url;
}
