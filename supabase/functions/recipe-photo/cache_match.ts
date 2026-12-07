// Cuándo dos recetas son «el mismo plato» para compartir la foto guardada en
// recipe_photo_cache. pg_trgm trae las parecidas; aquí se decide.
//
// Regla: las palabras importantes de los dos títulos deben ser las mismas
// (sin acentos, singular/plural igual). Las palabras de relleno no cuentan:
// «Lentejas de la abuela con chorizo» = «Lentejas con chorizo». Las que
// cambian el plato sí: «Pollo al horno» ≠ «Pollo al curry». Mejor sin foto de
// caché que con la de otro plato.

const FILLER = new Set([
  // Artículos, preposiciones y conjunciones.
  "a", "al", "con", "de", "del", "e", "el", "en", "la", "las", "lo", "los",
  "o", "para", "por", "u", "un", "una", "uno", "y",
  // Adjetivos que no cambian cómo se ve el plato.
  "abuela", "autentica", "autentico", "buenisima", "buenisimo", "casa",
  "casera", "casero", "clasica", "clasico", "deliciosa", "delicioso",
  "especial", "estilo", "express", "facil", "favorita", "favorito", "hogar",
  "madre", "mama", "mi", "minuto", "nuestra", "nuestro", "original",
  "perfecta", "perfecto", "plato", "rapida", "rapido", "receta", "rica",
  "rico", "sabrosa", "sabroso", "sencilla", "sencillo", "su", "super",
  "tipica", "tipico", "tradicional", "tu", "version",
]);

// Singular aproximado: «macarrones» → «macarron», «tomates» → «tomate».
function stem(w: string): string {
  if (w.length <= 3) return w;
  if (/[rnldj]es$/.test(w)) return w.slice(0, -2);
  if (w.endsWith("s")) return w.slice(0, -1);
  return w;
}

/// Palabras importantes del título, en orden y sin repetir:
/// «Lentejas de la Abuela con Chorizo» → «lenteja chorizo».
export function normalizeDishTitle(title: string): string {
  const out: string[] = [];
  const plain = title
    .toLowerCase()
    .normalize("NFD")
    .replace(/\p{M}/gu, "")
    .replace(/\([^)]*\)/g, " ")
    .replace(/[^a-z\s]/g, " ");
  for (const w of plain.split(/\s+/)) {
    if (!w) continue;
    const s = stem(w);
    if (FILLER.has(w) || FILLER.has(s) || out.includes(s)) continue;
    out.push(s);
  }
  return out.join(" ");
}

/// ¿Los dos títulos normalizados son el mismo plato?
export function sameDish(a: string, b: string): boolean {
  const wa = new Set(a.split(" ").filter(Boolean));
  const wb = new Set(b.split(" ").filter(Boolean));
  if (wa.size === 0 || wa.size !== wb.size) return false;
  for (const w of wa) if (!wb.has(w)) return false;
  return true;
}
