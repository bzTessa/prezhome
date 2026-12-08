/// Qué invitación a planificar enseña Hoy. Solo una a la vez: la más
/// urgente gana (hoy antes que mañana, mañana antes que la semana que viene).
enum PlanPrompt { today, tomorrow, nextWeek, none }

/// [nextWeekPlanned] es null cuando todavía no toca mirarlo (antes del
/// viernes).
PlanPrompt planPromptFor({
  required bool todayPlanned,
  required bool tomorrowPlanned,
  bool? nextWeekPlanned,
}) {
  if (!todayPlanned) return PlanPrompt.today;
  if (!tomorrowPlanned) return PlanPrompt.tomorrow;
  if (nextWeekPlanned == false) return PlanPrompt.nextWeek;
  return PlanPrompt.none;
}
