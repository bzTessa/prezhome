import '../models/task.dart';
import '../models/kid_school.dart';

/// Tipos de línea de "Tu día" en Inicio.
enum DayLineKind {
  defrost,
  defrostTomorrow,
  expiring,

  /// Lo que el plan cocina después de que caduque: congelarlo ya.
  freezeFirst,
  task,
  overdue,
  moreTasks,
  expired,
  shopping,

  /// "¿Qué tal estaba el curry descongelado?"
  thawRating,

  /// Peques: sacar el bocadillo del congelador (hoy o, por la noche, mañana).
  sandwich,
  sandwichTomorrow,

  /// Peques: el almuerzo que se lleva hoy (sin bocadillo congelado).
  kidSnack,

  /// Peques: una extraescolar de hoy. names = [qué, peque, hora, llevar].
  activity,
}

/// Una línea accionable de "Tu día": lo que toca hoy, ya decidido.
class DayLine {
  const DayLine(
    this.kind, {
    this.names = const [],
    this.count = 0,
    this.task,
    this.tasks = const [],
  });

  final DayLineKind kind;

  /// Nombres a mostrar (platos que descongelar, productos que caducan).
  final List<String> names;

  /// Cantidad a la que se refiere la línea (tareas de más, productos…).
  final int count;

  /// La tarea, en las líneas de tipo [DayLineKind.task].
  final HomeTask? task;

  /// Las tareas atrasadas, en la línea [DayLineKind.overdue].
  final List<HomeTask> tasks;
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Monta "Tu día" por urgencia: descongelar (y, por la noche, lo de mañana),
/// lo que caduca, las tareas de hoy y sin fecha (hasta [maxTasks]), las
/// atrasadas, lo ya caducado y la compra pendiente. Dos o más atrasadas van
/// juntas en una línea para ponerse al día de golpe, no una pared de tareas.
/// Lista vacía = la casa está al día.
List<DayLine> buildDayBrief({
  required DateTime today,
  List<String> defrost = const [],
  List<String> defrostTomorrow = const [],
  List<String> expiring = const [],
  List<String> freezeFirst = const [],
  int expired = 0,
  List<HomeTask> tasks = const [],
  int shopping = 0,
  int maxTasks = 3,
  List<String> thawRating = const [],
  List<DayLine> kids = const [],
}) {
  final t0 = _day(today);
  int rank(HomeTask t) {
    final due = t.nextDue ?? t.dueDate;
    if (due == null) return 2;
    return _day(due) == t0 ? 0 : 1;
  }

  final overdue = [
    for (final t in tasks)
      if (rank(t) == 1) t,
  ];
  final collapse = overdue.length >= 2;
  final sorted =
      [
        for (final t in tasks)
          if (!collapse || rank(t) != 1) t,
      ]..sort((a, b) {
        final r = rank(a).compareTo(rank(b));
        if (r != 0) return r;
        final da = a.nextDue ?? a.dueDate;
        final db = b.nextDue ?? b.dueDate;
        if (da == null || db == null) return 0;
        // Hoy: por hora de la fecha; atrasadas: la más reciente primero.
        return rank(a) == 0 ? da.compareTo(db) : db.compareTo(da);
      });
  return [
    if (defrost.isNotEmpty) DayLine(DayLineKind.defrost, names: defrost),
    if (defrostTomorrow.isNotEmpty)
      DayLine(DayLineKind.defrostTomorrow, names: defrostTomorrow),
    ...kids,
    if (freezeFirst.isNotEmpty)
      DayLine(
        DayLineKind.freezeFirst,
        names: freezeFirst.take(2).toList(),
        count: freezeFirst.length,
      ),
    if (expiring.isNotEmpty)
      DayLine(
        DayLineKind.expiring,
        names: expiring.take(2).toList(),
        count: expiring.length,
      ),
    for (final t in sorted.take(maxTasks)) DayLine(DayLineKind.task, task: t),
    if (sorted.length > maxTasks)
      DayLine(DayLineKind.moreTasks, count: sorted.length - maxTasks),
    if (collapse)
      DayLine(DayLineKind.overdue, count: overdue.length, tasks: overdue),
    if (expired > 0) DayLine(DayLineKind.expired, count: expired),
    if (shopping > 0) DayLine(DayLineKind.shopping, count: shopping),
    if (thawRating.isNotEmpty)
      DayLine(DayLineKind.thawRating, names: thawRating.take(1).toList()),
  ];
}

/// Lo de los peques en "Tu día" ([kids] = nombre -> su semana de cole):
/// - Bocadillo del congelador: por la mañana (hasta las 10) el de hoy; por
///   la noche ([evening]) el de mañana. Solo si quedan ([frozen]) y no se
///   han sacado ya para ese día ([takenFor]).
/// - Sin bocadillos congelados, por la mañana, qué se lleva de almuerzo
///   ([snackLabel] lo describe).
/// - Las extraescolares de hoy que aún no han acabado (una hora después
///   de empezar).
List<DayLine> kidDayLines({
  required DateTime now,
  required Map<String, KidSchool> kids,
  required int frozen,
  required bool evening,
  required String Function(KidSchool, DateTime) snackLabel,
  DateTime? takenFor,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = DateTime(now.year, now.month, now.day + 1);
  final morning = now.hour < 10;
  final out = <DayLine>[];
  final day = morning ? today : tomorrow;
  final taken =
      takenFor != null &&
      takenFor.year == day.year &&
      takenFor.month == day.month &&
      takenFor.day == day.day;
  // Quien lleva bocadillo del congelador ese día (hasta que se acaben).
  final fromFreezer = [
    for (final e in kids.entries)
      if (e.value.takesSandwich(day)) e.key,
  ].take(frozen).toList();
  if (frozen > 0 && (morning || evening) && !taken) {
    final names = fromFreezer;
    if (names.isNotEmpty) {
      out.add(
        DayLine(
          morning ? DayLineKind.sandwich : DayLineKind.sandwichTomorrow,
          names: names,
          count: names.length,
        ),
      );
    }
  }
  if (morning) {
    for (final e in kids.entries) {
      final s = e.value;
      if (!s.takesSnack(today)) continue;
      // Su bocadillo ya sale (o salió) del congelador.
      if (s.takesSandwich(today) && (taken || fromFreezer.contains(e.key))) {
        continue;
      }
      out.add(
        DayLine(DayLineKind.kidSnack, names: [e.key, snackLabel(s, today)]),
      );
    }
  }
  final minutes = now.hour * 60 + now.minute;
  for (final e in kids.entries) {
    for (final a in e.value.activitiesOn(today)) {
      final start = a.minutes;
      if (start != null && minutes > start + 60) continue;
      out.add(
        DayLine(
          DayLineKind.activity,
          names: [a.name, e.key, a.time ?? '', a.bring ?? ''],
        ),
      );
    }
  }
  return out;
}
