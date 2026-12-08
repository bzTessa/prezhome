// Personas de casa sin cuenta (home_people): edad o tipo, para que la semana
// encaje con niños y bebés aunque no tengan perfil.
const KIND: Record<string, string> = {
  adult: "adulto",
  teen: "adolescente",
  child: "niño o niña",
  baby: "bebé",
};

export function homePersonLine(
  p: { kind?: string | null; birth_date?: string | null },
  now = new Date(),
): string {
  if (p.birth_date) {
    const b = new Date(p.birth_date);
    const months = (now.getFullYear() - b.getFullYear()) * 12 +
      now.getMonth() - b.getMonth() - (now.getDate() < b.getDate() ? 1 : 0);
    if (months >= 0 && months < 24) {
      return `bebé de ${months} meses (sin sal ni azúcar añadidos, texturas según edad; come de lo de casa adaptado)`;
    }
    if (months >= 24) {
      const years = Math.floor(months / 12);
      return years < 13
        ? `niño o niña de ${years} años (ración más pequeña, sin picante)`
        : `${years} años`;
    }
  }
  const kind = KIND[p.kind ?? ""] ?? "persona";
  return p.kind === "child"
    ? `${kind} (ración más pequeña, sin picante)`
    : p.kind === "baby"
    ? `${kind} (sin sal ni azúcar añadidos)`
    : `${kind} sin datos`;
}
