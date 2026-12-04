// ============================================================================
// PrezHome · Edge Function: food-facts
// ============================================================================
// Consulta Open Food Facts (OFF) para obtener, dado el NOMBRE de un ingrediente
// (opcionalmente filtrando por supermercado/marca), datos REALES y prácticos:
//   - product_quantity: el FORMATO DE VENTA típico (p. ej. garbanzos de bote
//     ~400-570 g, lata de atún ~80 g), para que las cantidades de las recetas
//     sean normales en vez de "1060 g".
//   - nutrición por 100 g (kcal y macros) para poder calcular las calorías de
//     la receta sumando ingredientes en vez de estimarlas a ojo.
//
// OFF es colaborativo y gratuito (sin clave). La búsqueda por TEXTO va por
// search-a-licious (search.openfoodfacts.org): la antigua cgi/search.pl
// devuelve 503 a quien no tiene cuenta. Degradamos SIEMPRE:
// si no hay match o falla la red, devolvemos { found: false } (status 200) y la
// app usa su comportamiento previo (estimación IA). NUNCA 500 por esto.
//
// Seguridad: valida el JWT (como el resto de funciones). NO consume crédito de
// IA (no llama a Gemini). NO filtra por home porque OFF es un dato público
// genérico; solo exigimos sesión válida para no exponer la función abierta.
//
// Despliegue AUTOMÁTICO por CI (deploy.yml) al mergear a main.
// ============================================================================

import { createClient } from "jsr:@supabase/supabase-js@2";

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

// User-Agent recomendado por OFF (identifica la app; es buena práctica).
const OFF_UA = "PrezHome/1.0 (hogar app; openfoodfacts)";

interface FoodFacts {
  found: boolean;
  productName?: string;
  brand?: string;
  // Formato de venta en gramos/ml si OFF lo da (product_quantity).
  packageQuantity?: number | null;
  packageUnit?: string | null; // 'g' | 'ml' (según product_quantity_unit)
  // Nutrición por 100 g (o 100 ml) del producto.
  kcal100?: number | null;
  protein100?: number | null;
  carbs100?: number | null;
  fat100?: number | null;
  // Eco del código escaneado (si la consulta fue por barcode) y una pista de
  // categoría derivada de categories/categories_tags (puede faltar).
  barcode?: string | null;
  categoryHint?: string | null;
  // Foto REAL del producto en OFF si existe (image_url / image_front_url /
  // image_front_small_url). null si OFF no la da. La usan la lista de la compra
  // (foto real del alimento) y recipe-photo como respaldo keyless.
  imageUrl?: string | null;
}

// Extrae la mejor URL de foto de un producto OFF: prioriza la frontal pequeña
// (ligera para miniaturas), luego la frontal grande y por último image_url.
// Devuelve null si no hay ninguna cadena http(s) utilizable.
function productImageUrl(p: Record<string, unknown>): string | null {
  const candidates = [
    p["image_front_small_url"],
    p["image_front_url"],
    p["image_url"],
  ];
  for (const c of candidates) {
    if (typeof c === "string" && c.trim().startsWith("http")) return c.trim();
  }
  return null;
}

// Mapea una clave de súper de PrezHome a su marca/term de búsqueda en OFF.
// Para Mercadona la marca de distribuidor es "Hacendado"; para el resto usamos
// el propio nombre de la cadena como marca.
function brandTermFor(supermarket: string): string | null {
  const s = supermarket.trim().toLowerCase();
  if (!s) return null;
  const map: Record<string, string> = {
    mercadona: "Hacendado",
    lidl: "Lidl",
    carrefour: "Carrefour",
    dia: "Dia",
    alcampo: "Auchan",
    eroski: "Eroski",
    aldi: "Aldi",
    consum: "Consum",
  };
  return map[s] ?? supermarket;
}

function num(v: unknown): number | null {
  if (v === null || v === undefined) return null;
  const n = typeof v === "number" ? v : parseFloat(String(v));
  return Number.isFinite(n) ? n : null;
}

// Texto libre para search-a-licious sin su sintaxis (comillas, dos puntos…),
// más los filtros que se le añadan.
function offQuery(text: string, filters = ""): string {
  return `${text.replace(/[^\p{L}\p{N}]+/gu, " ").trim()} ${filters}`.trim();
}

// Busca en OFF por texto (y opcionalmente marca). Devuelve el primer producto
// con datos nutricionales utilizables, o null.
async function searchOFF(
  query: string,
  brand: string | null,
): Promise<FoodFacts | null> {
  try {
    const params = new URLSearchParams({
      q: offQuery(query, brand ? `brands:"${offQuery(brand)}"` : ""),
      langs: "es",
      page_size: "15",
      fields:
        "product_name,brands,quantity,product_quantity,product_quantity_unit,nutriments,image_url,image_front_url,image_front_small_url",
    });
    const url = `https://search.openfoodfacts.org/search?${params.toString()}`;
    const res = await fetch(url, { headers: { "User-Agent": OFF_UA } });
    if (!res.ok) return null;
    const data = await res.json();
    const products = Array.isArray(data?.hits) ? data.hits : [];
    if (products.length === 0) return null;

    // Elegimos el primer producto que tenga calorías por 100 g (dato clave).
    for (const p of products) {
      const n = p?.nutriments ?? {};
      const kcal = num(n["energy-kcal_100g"]) ?? num(n["energy-kcal"]);
      if (kcal === null) continue;
      return {
        found: true,
        productName: typeof p.product_name === "string" ? p.product_name : "",
        brand: Array.isArray(p.brands)
          ? p.brands.join(", ")
          : typeof p.brands === "string"
          ? p.brands
          : "",
        packageQuantity: num(p.product_quantity),
        packageUnit: typeof p.product_quantity_unit === "string"
          ? p.product_quantity_unit
          : null,
        kcal100: kcal,
        protein100: num(n["proteins_100g"]),
        carbs100: num(n["carbohydrates_100g"]),
        fat100: num(n["fat_100g"]),
        imageUrl: productImageUrl(p),
      };
    }
    return null;
  } catch (_e) {
    return null;
  }
}

// Deriva una pista de categoría legible a partir de categories (texto libre,
// separado por comas) o del primer categories_tags (p. ej. "en:breakfast-
// cereals"). Devuelve null si no hay nada aprovechable.
function categoryHintFrom(
  categories: unknown,
  categoriesTags: unknown,
): string | null {
  if (typeof categories === "string" && categories.trim()) {
    const first = categories.split(",")[0]?.trim();
    if (first) return first;
  }
  if (Array.isArray(categoriesTags) && categoriesTags.length > 0) {
    const tag = categoriesTags[0];
    if (typeof tag === "string" && tag.trim()) {
      // "en:breakfast-cereals" -> "breakfast cereals"
      const bare = tag.includes(":") ? tag.split(":").pop()! : tag;
      return bare.replace(/-/g, " ").trim() || null;
    }
  }
  return null;
}

// Consulta OFF por CÓDIGO DE BARRAS (EAN/UPC) con el endpoint v2 directo del
// producto. Degrada SIEMPRE a { found: false } (status != 1, producto ausente,
// red caída o excepción): nunca lanza. Prefiere product_name_es sobre
// product_name. Mapea al MISMO shape FoodFacts, añadiendo barcode y categoryHint.
// Lo que no es comida (desodorante, toallitas, bolsas) no está en Open Food
// Facts sino en sus bases hermanas: se prueban en orden.
const BARCODE_HOSTS = [
  "world.openfoodfacts.org",
  "world.openbeautyfacts.org",
  "world.openproductsfacts.org",
];

async function lookupByBarcode(barcode: string): Promise<FoodFacts> {
  for (const host of BARCODE_HOSTS) {
    const facts = await lookupByBarcodeIn(host, barcode);
    if (facts.found) return facts;
  }
  return { found: false };
}

async function lookupByBarcodeIn(
  host: string,
  barcode: string,
): Promise<FoodFacts> {
  try {
    const fields = [
      "product_name",
      "product_name_es",
      "generic_name_es",
      "generic_name",
      "brands",
      "quantity",
      "product_quantity",
      "product_quantity_unit",
      "categories",
      "categories_tags",
      "nutriments",
      "image_url",
      "image_front_url",
      "image_front_small_url",
    ].join(",");
    const url =
      `https://${host}/api/v2/product/${encodeURIComponent(barcode)}.json?fields=${fields}`;
    const res = await fetch(url, {
      headers: { "User-Agent": OFF_UA },
      signal: AbortSignal.timeout(8000),
    });
    if (!res.ok) return { found: false };
    const data = await res.json();
    if (data?.status !== 1 || !data?.product) return { found: false };

    const p = data.product;
    const n = p?.nutriments ?? {};
    const nameEs = typeof p.product_name_es === "string"
      ? p.product_name_es.trim()
      : "";
    const name = typeof p.product_name === "string" ? p.product_name.trim() : "";
    const generic = [p.generic_name_es, p.generic_name]
      .find((v) => typeof v === "string" && v.trim() !== "")
      ?.trim() ?? "";
    // Sin ningún nombre no sirve para el alta: se prueba la siguiente base.
    if (!nameEs && !name && !generic) return { found: false };
    return {
      found: true,
      productName: nameEs || name || generic,
      brand: typeof p.brands === "string" ? p.brands : "",
      packageQuantity: num(p.product_quantity),
      packageUnit: typeof p.product_quantity_unit === "string"
        ? p.product_quantity_unit
        : null,
      kcal100: num(n["energy-kcal_100g"]) ?? num(n["energy-kcal"]),
      protein100: num(n["proteins_100g"]),
      carbs100: num(n["carbohydrates_100g"]),
      fat100: num(n["fat_100g"]),
      barcode,
      categoryHint: categoryHintFrom(p.categories, p.categories_tags),
      imageUrl: productImageUrl(p),
    };
  } catch (_e) {
    return { found: false };
  }
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") return json({ error: "Método no permitido" }, 405);

  try {
    const supabaseUrl = Deno.env.get("SUPABASE_URL");
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
    if (!supabaseUrl || !serviceKey) {
      return json({ error: "Configuración del servidor incompleta" }, 500);
    }

    // Sesión válida (no filtramos por hogar: OFF es dato público genérico).
    const jwt = (req.headers.get("Authorization") ?? "")
      .replace("Bearer ", "")
      .trim();
    if (!jwt) return json({ error: "No autenticado" }, 401);
    const admin = createClient(supabaseUrl, serviceKey);
    const { data: userData, error: userErr } = await admin.auth.getUser(jwt);
    if (userErr || !userData?.user) {
      return json({ error: "Sesión inválida" }, 401);
    }

    const body = await req.json().catch(() => ({}));
    const barcode = (body?.barcode ?? "").toString().trim();
    const name = (body?.name ?? "").toString().trim();
    const supermarket = (body?.supermarket ?? "").toString().trim();

    // Si viene un código de barras, usamos el endpoint directo de producto de
    // OFF (no requiere nombre). Nunca 500 por un fallo de lookup: devolvemos
    // { found: false } con HTTP 200 y la app cae al alta manual.
    if (barcode) {
      return json(await lookupByBarcode(barcode));
    }

    if (!name) return json({ error: "Falta el nombre del alimento" }, 400);

    // 1) Si hay súper, probamos primero con su marca (producto real del súper).
    // 2) Si no hay match con marca, probamos sin marca (producto genérico OFF).
    let result: FoodFacts | null = null;
    const brand = brandTermFor(supermarket);
    if (brand) {
      result = await searchOFF(name, brand);
    }
    result ??= await searchOFF(name, null);

    if (result === null) {
      return json({ found: false });
    }
    return json(result);
  } catch (e) {
    console.error(e);
    return json({ found: false });
  }
});
