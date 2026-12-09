// Personas de casa sin cuenta (home_people): edad o tipo, para que la semana
// encaje con niños y bebés aunque no tengan perfil.
const KIND: Record<string, string> = {
  adult: "adulto",
  teen: "adolescente",
  child: "niño o niña",
  baby: "bebé",
};

const DAYS = ["", "lunes", "martes", "miércoles", "jueves", "viernes", "sábado", "domingo"];

// Días que un peque come en el comedor del cole (home_people.school), para
// que la cena complemente y la comida de esos días sea para menos.
export function canteenNote(school: unknown, now = new Date()): string {
  if (!school || typeof school !== "object") return "";
  const s = school as { canteen?: unknown; holidays_until?: unknown };
  const days = Array.isArray(s.canteen)
    ? s.canteen.filter((d): d is number => typeof d === "number" && d >= 1 && d <= 7)
    : [];
  if (days.length === 0) return "";
  if (typeof s.holidays_until === "string") {
    const until = new Date(s.holidays_until);
    if (!isNaN(until.getTime()) && until >= now) return "";
  }
  const sorted = [...new Set(days)].sort();
  const list = sorted.join(",") === "1,2,3,4,5"
    ? "de lunes a viernes"
    : "los " + sorted.map((d) => DAYS[d]).join(", ");
  return `; come en el comedor del cole ${list} (esos días no come en casa a mediodía: la cena, que complemente)`;
}

export function homePersonLine(
  p: { kind?: string | null; birth_date?: string | null; school?: unknown },
  now = new Date(),
): string {
  return baseLine(p, now) + canteenNote(p.school, now);
}

function baseLine(
  p: { kind?: string | null; birth_date?: string | null },
  now: Date,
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
