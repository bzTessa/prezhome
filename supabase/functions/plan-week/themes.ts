// "Semanas listas": temas que se pueden pedir a plan-week. La app manda solo
// la clave; el texto para la IA vive aquí (nada libre del cliente).
export const PLAN_THEMES: Record<string, string> = {
  cheap:
    "SEMANA BARATA: ingredientes económicos y de temporada (legumbre, huevo, pollo, verdura de temporada, pescado congelado). Repite ingredientes entre recetas para gastar cada paquete entero y no comprar de más.",
  quick:
    "SEMANA RÁPIDA: cada receta lista en 30 minutos o menos contando preparación y cocción.",
  protein:
    "ALTA EN PROTEÍNA: al menos 30 g de proteína por ración en comidas y cenas (legumbre, huevo, pescado, carne blanca, lácteos), sin pasarse de calorías.",
  veggie:
    "VEGETARIANA: nada de carne ni pescado; proteína de legumbre, huevo, lácteos y frutos secos.",
  light:
    "LIGERA: unas calorías algo por debajo de lo habitual, mucha verdura, cocinados sencillos (plancha, horno, vapor) y cenas muy ligeras.",
  no_oven:
    "SIN HORNO: ninguna receta usa horno; sartén, olla, microondas o sin cocinar.",
  lunchbox:
    "PARA LLEVAR EN TÁPER: las comidas aguantan bien en un táper hasta el día siguiente y se comen frías o recalentadas en microondas.",
  kids:
    "PARA PEQUES: platos que suelen gustar a los niños, sin picante ni alcohol, fáciles de comer, con verdura bien integrada.",
  pantry:
    "CON LO QUE HAY EN CASA: usa al máximo lo que hay en casa y que la compra sea lo mínimo posible.",
};

export function themeLine(theme: unknown): string {
  const t = PLAN_THEMES[(theme ?? "").toString()];
  return t ? `\n- Tema de la semana (manda sobre lo demás salvo alergias): ${t}` : "";
}

export function pantryLimit(theme: unknown): number {
  return theme === "pantry" ? 80 : 25;
}
