import 'calendar_days.dart';
import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';

/// Habitaciones de la casa donde se hacen las tareas. 'all' (toda la casa)
/// no es una habitación: esas tareas no salen en «Por habitación».
const roomZones = [
  'kitchen',
  'bathroom',
  'bedroom',
  'living',
  'laundry',
  'outside',
];

// Palabras (sin acentos, por inicio de palabra) que delatan la habitación.
// Gana la primera que encaja: el baño antes que la cocina ("Sacar la basura
// del baño"), la cocina antes que el lavadero ("rentaplats").
const _zoneWords = <String, List<String>>{
  'bathroom': [
    'bano', 'vater', 'inodoro', 'ducha', 'banera', 'lavabo', 'toalla', //
    'bath', 'toilet', 'shower', 'towel', 'bany', 'dutxa', 'wc',
  ],
  'kitchen': [
    'cocina', 'nevera', 'frigo', 'horno', 'vitro', 'encimera', 'fregadero',
    'microondas', 'lavavajillas', 'plato', 'vajilla', 'basura', 'despensa',
    'campana', //
    'kitchen', 'fridge', 'oven', 'dish', 'hob', 'sink', 'trash', 'pantry',
    'cuina', 'forn', 'rentaplats', 'escombrari',
  ],
  'laundry': [
    'lavadora', 'ropa', 'tender', 'plancha', 'secadora', 'colada', //
    'laundry', 'clothes', 'iron', 'dryer', 'washer', 'roba', 'planxa',
    'rentadora', 'assecadora',
  ],
  'bedroom': [
    'dormitorio', 'habitacion', 'cama', 'sabana', 'colchon', 'armario',
    'mesilla', //
    'bedroom', 'bed', 'sheet', 'mattress', 'wardrobe', 'llit', 'llencol',
  ],
  'living': [
    'salon', 'sofa', 'cojin', 'estanteria', //
    'living', 'lounge', 'couch', 'sala',
  ],
  'outside': [
    'terraza', 'balcon', 'jardin', 'patio', 'garaje', 'cesped', 'piscina', //
    'terrace', 'balcony', 'garden', 'yard', 'garage', 'lawn', 'pool',
    'terrassa',
  ],
};

String _plain(String s) {
  const from = 'áàäâãéèëêíìïîóòöôõúùüûñçß';
  const to = 'aaaaaeeeeiiiiooooouuuuncs';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b.toString();
}

/// Habitación que sugiere el nombre de la tarea, o null si no dice ninguna
/// ("Aspirar" se hace en toda la casa).
String? guessZone(String title) {
  final words = _plain(title).split(RegExp(r'[^a-z]+'));
  for (final e in _zoneWords.entries) {
    if (e.value.any((k) => words.any((w) => w.startsWith(k)))) return e.key;
  }
  return null;
}

/// Dónde se hace [t]: la elegida o la deducida; 'all' si ninguna.
String zoneOf(HomeTask t) => t.zone ?? guessZone(t.title) ?? 'all';

/// Dibujo de la habitación (estilo cálido).
String zoneImage(String zone) =>
    'assets/images/${switch (zone) {
      'kitchen' => 'est_cocina',
      'bathroom' => 'est_bano',
      'bedroom' => 'est_dormitorio',
      'living' => 'est_salon',
      'laundry' => 'est_lavadero',
      'outside' => 'est_exterior',
      _ => 'est_otra',
    }}.png';

IconData zoneIcon(String zone) => switch (zone) {
  'kitchen' => Icons.soup_kitchen_rounded,
  'bathroom' => Icons.bathtub_rounded,
  'bedroom' => Icons.bed_rounded,
  'living' => Icons.weekend_rounded,
  'laundry' => Icons.local_laundry_service_rounded,
  'outside' => Icons.yard_rounded,
  _ => Icons.home_rounded,
};

/// Fondo suave y color de cada habitación.
(Color, Color) zoneColors(String zone) => switch (zone) {
  'kitchen' => (AppColors.peachBg, AppColors.peach),
  'bathroom' => (AppColors.frostBg, AppColors.frost),
  'bedroom' || 'laundry' => (AppColors.lilacBg, AppColors.lilac),
  'living' => (AppColors.terracottaBg, AppColors.terracotta),
  'outside' => (AppColors.sageBg, AppColors.sage),
  _ => (AppColors.peachBg, AppColors.woodDark),
};

/// Un paso del repaso: "Mesilla: vasos a la cocina" → (Mesilla, vasos a la
/// cocina). Sin dos puntos, todo es el título.
({String title, String? detail}) splitStep(String step) {
  final i = step.indexOf(':');
  if (i <= 0) return (title: step.trim(), detail: null);
  final detail = step.substring(i + 1).trim();
  return (
    title: step.substring(0, i).trim(),
    detail: detail.isEmpty ? null : detail,
  );
}

/// Minutos aproximados de un repaso: unos dos por paso, al menos cinco.
int repasoMinutes(int steps) => (steps * 2).clamp(5, 60);

/// Cómo va una habitación hoy.
class RoomStatus {
  const RoomStatus({
    required this.zone,
    required this.tasks,
    required this.dueToday,
    required this.doneToday,
    required this.overdue,
    this.repaso,
  });

  final String zone;

  /// Todas las tareas de la habitación (también el repaso).
  final List<HomeTask> tasks;

  /// Pendientes de hoy o atrasadas.
  final int dueToday;
  final int doneToday;
  final int overdue;
  final HomeTask? repaso;

  /// Parte hecha del día (1 si no quedaba nada).
  double get progress {
    final total = dueToday + doneToday;
    return total == 0 ? 1 : doneToday / total;
  }

  /// Días desde el último repaso (null si nunca se hizo o no hay repaso).
  int? repasoDaysAgo(DateTime today) {
    final last = repaso?.lastCompletedAt?.toLocal();
    if (last == null) return null;
    final t = DateTime(today.year, today.month, today.day);
    return calendarDays(DateTime(last.year, last.month, last.day), t);
  }
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Estado de cada habitación con alguna tarea, en el orden de [roomZones].
/// Una tarea cuenta como pendiente hoy si su próxima fecha es hoy o antes
/// (o no tiene fecha), y como hecha hoy si se completó hoy.
List<RoomStatus> roomStatuses(List<HomeTask> tasks, DateTime now) {
  final today = _day(now);
  final out = <RoomStatus>[];
  for (final z in roomZones) {
    final mine = [
      for (final t in tasks)
        if (zoneOf(t) == z) t,
    ];
    if (mine.isEmpty) continue;
    var due = 0, done = 0, late = 0;
    for (final t in mine) {
      final last = (t.completedAt ?? t.lastCompletedAt)?.toLocal();
      if (last != null && _day(last) == today) done++;
      if (t.isDone) continue;
      final d = t.nextDue ?? t.dueDate;
      if (d == null || !_day(d).isAfter(today)) due++;
      if (d != null && _day(d).isBefore(today)) late++;
    }
    out.add(
      RoomStatus(
        zone: z,
        tasks: mine,
        dueToday: due,
        doneToday: done,
        overdue: late,
        repaso: mine.where((t) => t.isRepaso).firstOrNull,
      ),
    );
  }
  return out;
}
