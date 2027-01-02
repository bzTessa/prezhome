/// Días de calendario de [from] a [to] (negativo si [to] va antes), sin
/// mirar la hora. `to.difference(from).inDays` falla el día del cambio de
/// hora de marzo: de medianoche a medianoche son 23 h y "dentro de 2 días"
/// salía "dentro de 1".
int calendarDays(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
