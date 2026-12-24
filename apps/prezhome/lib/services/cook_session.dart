import 'dart:convert';

import 'file_local_store.dart';

/// Un temporizador en marcha del modo cocina. [slot] es cuál de los tiempos
/// del paso; negativo si se pidió por voz.
class CookTimer {
  CookTimer({
    required this.step,
    required this.slot,
    required this.id,
    required this.end,
    required this.total,
  });

  final int step;
  final int slot;

  /// Id de su aviso en el móvil.
  final int id;

  /// Hora de fin (y no segundos restantes): no se desfasa aunque la app pase
  /// a segundo plano.
  DateTime end;
  Duration total;

  Duration get left {
    final d = end.difference(DateTime.now());
    return d.isNegative ? Duration.zero : d;
  }

  Map<String, dynamic> toJson() => {
    'step': step,
    'slot': slot,
    'id': id,
    'end': end.millisecondsSinceEpoch,
    'total': total.inSeconds,
  };

  factory CookTimer.fromJson(Map<String, dynamic> m) => CookTimer(
    step: m['step'] as int,
    slot: m['slot'] as int,
    id: m['id'] as int,
    end: DateTime.fromMillisecondsSinceEpoch(m['end'] as int),
    total: Duration(seconds: m['total'] as int),
  );
}

/// Por dónde se iba cocinando: salir, contestar una llamada o que el móvil
/// cierre la app no hace empezar de cero ni pierde los temporizadores.
class CookSession {
  CookSession({
    required this.page,
    required this.ready,
    required this.used,
    required this.timers,
    required this.startedAt,
  });

  final int page;
  final Set<int> ready;
  final Set<String> used;
  final List<CookTimer> timers;
  final DateTime startedAt;

  static const _maxAge = Duration(hours: 12);
  static final _store = FileLocalStore(folderName: 'cooking');

  /// La misma receta con los mismos pasos; sin los números, para que valga
  /// aunque se cambien las raciones.
  static String keyOf(String title, Iterable<String> steps) {
    final text = '$title|${steps.join('|')}'.replaceAll(RegExp(r'[\d.,]'), '');
    var hash = 0;
    for (final c in text.codeUnits) {
      hash = (hash * 31 + c) & 0x3fffffff;
    }
    return 'cook_$hash';
  }

  Map<String, dynamic> toJson() => {
    'page': page,
    'ready': ready.toList(),
    'used': used.toList(),
    'timers': [for (final t in timers) t.toJson()],
    'started': startedAt.millisecondsSinceEpoch,
    'saved': DateTime.now().millisecondsSinceEpoch,
  };

  /// Null si no se entiende o es de otro día.
  static CookSession? parse(String raw, {DateTime? now}) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final saved = DateTime.fromMillisecondsSinceEpoch(m['saved'] as int);
      final at = now ?? DateTime.now();
      if (at.difference(saved) > _maxAge) return null;
      return CookSession(
        page: m['page'] as int,
        ready: {...(m['ready'] as List).cast<int>()},
        used: {...(m['used'] as List).cast<String>()},
        timers: [
          for (final t in m['timers'] as List)
            CookTimer.fromJson(t as Map<String, dynamic>),
        ],
        startedAt: DateTime.fromMillisecondsSinceEpoch(m['started'] as int),
      );
    } catch (_) {
      return null;
    }
  }

  static Future<CookSession?> load(String key) async {
    final raw = await _store.read(key);
    return raw == null ? null : parse(raw);
  }

  Future<void> save(String key) => _store.write(key, jsonEncode(toJson()));
  static Future<void> clear(String key) => _store.remove(key);
}
