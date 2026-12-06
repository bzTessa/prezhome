import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'file_local_store.dart';

/// Semana de la casa: qué días de esta semana (lunes a domingo) la casa
/// quedó al día. Cuenta lo que haga cualquiera del hogar al tachar una tarea
/// y las comidas que apunta la propia persona. Es un objetivo común, no una
/// racha personal.
class HouseWeek {
  const HouseWeek({
    required this.days,
    required this.todayIndex,
    required this.completedWeeks,
  });

  /// Lunes a domingo: true si ese día la casa quedó al día.
  final List<bool> days;

  /// 0 = lunes … 6 = domingo.
  final int todayIndex;

  /// Semanas completas que lleva el hogar (deciden Mi colección).
  final int completedWeeks;

  /// Con un día libre basta: 6 de 7 completan la semana.
  static const daysToComplete = 6;

  int get doneDays => days.where((d) => d).length;
  bool get doneToday => days[todayIndex];
  bool get complete => doneDays >= daysToComplete;

  static DateTime _date(DateTime d) => DateTime(d.year, d.month, d.day);
  static DateTime _monday(DateTime d) =>
      _date(d).subtract(Duration(days: d.weekday - 1));

  /// Calcula la semana actual y cuántas semanas completas hay en [active].
  static HouseWeek count(Set<DateTime> active, DateTime now) {
    final dates = {for (final d in active) _date(d)};
    final monday = _monday(now);
    final days = [
      for (var i = 0; i < 7; i++)
        dates.contains(DateTime(monday.year, monday.month, monday.day + i)),
    ];
    final perWeek = <DateTime, int>{};
    for (final d in dates) {
      perWeek.update(_monday(d), (n) => n + 1, ifAbsent: () => 1);
    }
    final completed = perWeek.values.where((n) => n >= daysToComplete).length;
    return HouseWeek(
      days: days,
      todayIndex: now.weekday - 1,
      completedWeeks: completed,
    );
  }

  static final _settings = FileLocalStore(folderName: 'settings');
  static const _bestKey = 'house_weeks_best';

  /// Semanas completas guardadas en este móvil (no bajan aunque los datos
  /// viejos salgan de la ventana de lectura).
  static Future<int> best() async {
    try {
      return int.tryParse(await _settings.read(_bestKey) ?? '') ?? 0;
    } catch (_) {
      return 0;
    }
  }

  static Future<int> rememberBest(int weeks) async {
    final b = await best();
    if (weeks <= b) return b;
    try {
      await _settings.write(_bestKey, '$weeks');
    } catch (_) {}
    return weeks;
  }

  /// Lee el último año: tareas de todo el hogar y comidas propias.
  static Future<HouseWeek?> load(SupabaseClient client) async {
    final user = client.auth.currentUser;
    if (user == null) return null;
    final since = DateTime.now()
        .subtract(const Duration(days: 365))
        .toUtc()
        .toIso8601String();
    try {
      // La RLS deja leer los puntos de todo el hogar.
      final tasks = await client
          .from('task_points')
          .select('created_at')
          .gte('created_at', since);
      final meals = await client
          .from('food_log_entries')
          .select('created_at')
          .eq('user_id', user.id)
          .gte('created_at', since);
      final w = count({
        for (final r in [...tasks as List, ...meals as List])
          DateTime.parse(r['created_at'] as String).toLocal(),
      }, DateTime.now());
      final best = await rememberBest(w.completedWeeks);
      return HouseWeek(
        days: w.days,
        todayIndex: w.todayIndex,
        completedWeeks: best,
      );
    } catch (e) {
      debugPrint('HouseWeek.load error: $e');
      return null;
    }
  }
}
