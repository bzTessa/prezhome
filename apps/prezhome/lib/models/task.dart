class HomeTask {
  final String id;
  final String homeId;
  final String title;
  final String? notes;
  final int points;
  // Esfuerzo estimado de la tarea (informativo). Independiente de 'points',
  // que es el valor que suma al marcador al completarla.
  final int effortPoints;
  // once | daily | weekly | custom_interval | custom_weekdays
  final String recurrence;
  final int? intervalCount; // para custom_interval (ej. 3)
  final String? intervalUnit; // 'day' | 'week' | 'month' | 'year'
  final List<int> weekdays; // para custom_weekdays: 1=Lun..7=Dom
  final String? assignedTo; // user id, o null = cualquiera

  /// Por turnos: al hacerla, pasa a la siguiente persona de casa.
  final bool rotates;
  final DateTime? dueDate;
  final String? dueTime; // hora "HH:mm" opcional
  // Proxima fecha en la que la tarea debe volver a aparecer como pendiente.
  // Para 'once' coincide con dueDate; para recurrentes la avanzamos al
  // completarla con [computeNextDue]. Puede ser null (tarea sin fecha).
  final DateTime? nextDue;
  final DateTime? lastCompletedAt;
  final bool isDone;
  final String? completedBy;
  final DateTime? completedAt;

  /// Dónde se hace: kitchen, bathroom, bedroom, living, laundry, outside o
  /// 'all' (toda la casa). Null = se deduce del nombre (ver task_zones.dart).
  final String? zone;

  /// Pasos del repaso de una habitación ("Paso: detalle"). Con pasos, la
  /// tarea se hace paso a paso.
  final List<String> steps;

  HomeTask({
    required this.id,
    required this.homeId,
    required this.title,
    this.notes,
    this.points = 10,
    this.effortPoints = 10,
    this.recurrence = 'once',
    this.intervalCount,
    this.intervalUnit,
    this.weekdays = const [],
    this.assignedTo,
    this.rotates = false,
    this.dueDate,
    this.dueTime,
    this.nextDue,
    this.lastCompletedAt,
    this.isDone = false,
    this.completedBy,
    this.completedAt,
    this.zone,
    this.steps = const [],
  });

  bool get isRepaso => steps.isNotEmpty;

  factory HomeTask.fromMap(Map<String, dynamic> map) {
    final rawWeekdays = map['weekdays'];
    return HomeTask(
      id: map['id'],
      homeId: map['home_id'],
      title: map['title'],
      notes: map['notes'],
      points: map['points'] ?? 10,
      // Filas antiguas no tienen la columna effort_points: caemos a points y
      // en ultimo caso a 10 para mantener fromMap tolerante a nulos.
      effortPoints: map['effort_points'] ?? map['points'] ?? 10,
      recurrence: map['recurrence'] ?? 'once',
      intervalCount: map['interval_count'],
      intervalUnit: map['interval_unit'],
      weekdays: rawWeekdays is List
          ? rawWeekdays.map((e) => (e as num).toInt()).toList()
          : const [],
      assignedTo: map['assigned_to'],
      rotates: map['rotates'] == true,
      dueDate: map['due_date'] != null
          ? DateTime.tryParse(map['due_date'])
          : null,
      dueTime: _shortTime(map['due_time']),
      nextDue: map['next_due'] != null
          ? DateTime.tryParse(map['next_due'])
          : null,
      lastCompletedAt: map['last_completed_at'] != null
          ? DateTime.tryParse(map['last_completed_at'])
          : null,
      isDone: map['is_done'] ?? false,
      completedBy: map['completed_by'],
      completedAt: map['completed_at'] != null
          ? DateTime.tryParse(map['completed_at'])
          : null,
      zone: map['zone'] as String?,
      steps: map['steps'] is List
          ? [for (final s in map['steps'] as List) s.toString()]
          : const [],
    );
  }

  Map<String, dynamic> toInsertMap({required String createdBy}) {
    return {
      'home_id': homeId,
      'title': title,
      'notes': notes,
      'points': points,
      'effort_points': effortPoints,
      'recurrence': recurrence,
      'interval_count': recurrence == 'custom_interval' ? intervalCount : null,
      'interval_unit': recurrence == 'custom_interval' ? intervalUnit : null,
      'weekdays': recurrence == 'custom_weekdays' ? weekdays : null,
      'assigned_to': assignedTo,
      // Solo se manda si va por turnos: así crear tareas no depende de la
      // columna (0086) en bases que aún no la tengan.
      if (rotates && recurrence != 'once') 'rotates': true,
      'due_date': dueDate?.toIso8601String().split('T').first,
      // La primera aparicion de una tarea nueva es su fecha limite (si la hay).
      // Para recurrentes sin fecha, next_due = hoy para que entre en el flujo.
      'next_due': (dueDate ?? (recurrence == 'once' ? null : DateTime.now()))
          ?.toIso8601String()
          .split('T')
          .first,
      'due_time': dueTime, // "HH:mm" o null
      // Solo si hay algo: crear tareas no depende de las columnas (0124).
      if (zone != null) 'zone': zone,
      if (steps.isNotEmpty) 'steps': steps,
      'created_by': createdBy,
    };
  }

  /// Datos de reprogramacion al completar una recurrente. Avanza due_date y
  /// next_due a [next], marca la ultima vez completada (y quien la hizo) y deja
  /// is_done=false para que la tarea reaparezca en su proxima ocurrencia. No
  /// toca assigned_to: el responsable de una recurrente se conserva.
  static Map<String, dynamic> rescheduleMap({
    required DateTime next,
    required String completedBy,
  }) {
    final nextKey = DateTime(
      next.year,
      next.month,
      next.day,
    ).toIso8601String().split('T').first;
    final nowIso = DateTime.now().toIso8601String();
    return {
      'due_date': nextKey,
      'next_due': nextKey,
      'is_done': false,
      'completed_by': completedBy,
      'completed_at': nowIso,
      'last_completed_at': nowIso,
    };
  }

  /// Datos al completar una tarea puntual ('once'): se marca como hecha.
  static Map<String, dynamic> completeOnceMap({required String completedBy}) {
    final nowIso = DateTime.now().toIso8601String();
    return {
      'is_done': true,
      'completed_by': completedBy,
      'completed_at': nowIso,
      'last_completed_at': nowIso,
    };
  }

  /// Calcula la SIGUIENTE fecha de aparicion de la tarea a partir de [from]
  /// (normalizada a dia, sin hora) segun su recurrencia:
  ///   - 'once'            -> null (no se reprograma, es puntual).
  ///   - 'daily'           -> [from] + 1 dia.
  ///   - 'weekly'          -> [from] + 7 dias.
  ///   - 'custom_interval' -> [from] + intervalCount * (dia|semana|mes|año)
  ///                          segun intervalUnit. Meses y años van por
  ///                          calendario: del 31 de enero + 1 mes sale el 28
  ///                          (o 29) de febrero, no el 3 de marzo.
  ///   - 'custom_weekdays' -> el proximo dia marcado en [weekdays] (1=Lun..
  ///                          7=Dom) ESTRICTAMENTE posterior a [from], con wrap
  ///                          a la semana siguiente (de domingo a lunes). Si no
  ///                          hay dias marcados, devuelve null.
  /// Metodo puro y testeable: solo depende de los campos de recurrencia y de
  /// [from]; no toca red ni estado.
  /// Próxima fecha al completarla [now]. Si se hace antes de tiempo, se
  /// cuenta desde el día que tocaba: la basura de los lunes hecha el domingo
  /// sigue tocando el lunes siguiente, y la de lunes y jueves hecha el
  /// miércoles no vuelve a salir al día siguiente.
  DateTime? nextDueAfterDone(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final due = nextDue ?? dueDate;
    final dueDay = due == null ? null : DateTime(due.year, due.month, due.day);
    final from = dueDay != null && dueDay.isAfter(today) ? dueDay : today;
    return computeNextDue(from);
  }

  DateTime? computeNextDue(DateTime from) {
    final base = DateTime(from.year, from.month, from.day);
    switch (recurrence) {
      case 'once':
        return null;
      case 'daily':
        return base.add(const Duration(days: 1));
      case 'weekly':
        return base.add(const Duration(days: 7));
      case 'custom_interval':
        final n = (intervalCount == null || intervalCount! < 1)
            ? 1
            : intervalCount!;
        return switch (intervalUnit) {
          'month' => addMonths(base, n),
          'year' => addMonths(base, n * 12),
          'week' => base.add(Duration(days: n * 7)),
          _ => base.add(Duration(days: n)),
        };
      case 'custom_weekdays':
        if (weekdays.isEmpty) return null;
        final marked = weekdays.toSet();
        // Buscamos el proximo dia (1..7) marcado dentro de los proximos 7 dias.
        for (var i = 1; i <= 7; i++) {
          final candidate = base.add(Duration(days: i));
          // DateTime.weekday: 1=Lun..7=Dom, mismo criterio que weekdays.
          if (marked.contains(candidate.weekday)) return candidate;
        }
        return null;
      default:
        return null;
    }
  }

  /// Mantenimiento de la casa: lo que vuelve cada mes o más (filtros,
  /// caldera, ITV...). Se agrupa aparte en Tareas.
  bool get isMaintenance {
    if (recurrence != 'custom_interval') return false;
    final n = intervalCount ?? 1;
    return switch (intervalUnit) {
      'month' || 'year' => true,
      'week' => n >= 4,
      _ => n >= 28,
    };
  }

  /// Normaliza una hora que puede venir como "20:00:00" a "20:00".
  static String? _shortTime(dynamic raw) {
    if (raw == null) return null;
    final s = raw.toString();
    final parts = s.split(':');
    if (parts.length >= 2) return '${parts[0].padLeft(2, '0')}:${parts[1]}';
    return s;
  }

  /// Predicado puro: una tarea no tiene responsable asignado cuando
  /// assigned_to == null (la puede hacer cualquiera del hogar).
  bool get isInPool => assignedTo == null;
}

/// Filtro por persona: [userId] null = todas. Las sin asignar salen siempre.
bool taskMatchesFilter(HomeTask t, String? userId) =>
    userId == null || t.assignedTo == null || t.assignedTo == userId;

/// Agrupa tareas (ya ordenadas por fecha) por día; las sin fecha (clave null)
/// van al final.
List<MapEntry<DateTime?, List<HomeTask>>> groupUpcomingByDay(
  List<HomeTask> tasks,
) {
  final groups = <DateTime, List<HomeTask>>{};
  final undated = <HomeTask>[];
  for (final t in tasks) {
    final due = t.nextDue ?? t.dueDate;
    if (due == null) {
      undated.add(t);
    } else {
      groups
          .putIfAbsent(DateTime(due.year, due.month, due.day), () => [])
          .add(t);
    }
  }
  return [...groups.entries, if (undated.isNotEmpty) MapEntry(null, undated)];
}

/// [d] + [months] meses de calendario, sin pasarse del último día del mes
/// (31 ene + 1 mes = 28/29 feb).
DateTime addMonths(DateTime d, int months) {
  final total = d.year * 12 + (d.month - 1) + months;
  final y = total ~/ 12;
  final m = total % 12 + 1;
  final last = DateTime(y, m + 1, 0).day;
  return DateTime(y, m, d.day > last ? last : d.day);
}
