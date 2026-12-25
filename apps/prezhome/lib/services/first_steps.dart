import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'offline_provider.dart';

/// Pasos de «Primeros pasos» en Hoy, en orden.
enum FirstStep { plan, list, pantry, tasks, invite }

/// Estado de la guía de bienvenida: qué pasos se han hecho y qué pistas de
/// pestaña ya se vieron. Solo existe para cuentas recién creadas (lo empieza
/// el cuestionario) y se guarda en el móvil.
@immutable
class FirstStepsState {
  const FirstStepsState({
    this.withInvite = false,
    this.withPlan = true,
    this.withTasks = false,
    this.done = const {},
    this.hints = const {},
    this.off = false,
  });

  /// Solo si en casa hay alguien más que pueda tener cuenta.
  final bool withInvite;

  /// Solo si el usuario quiere planificar comidas.
  final bool withPlan;

  /// Solo si eligió las tareas del hogar: la pestaña Casa empieza vacía.
  final bool withTasks;
  final Set<FirstStep> done;

  /// Pestañas cuya pista de una frase ya salió.
  final Set<String> hints;

  /// Cerrada a mano.
  final bool off;

  List<FirstStep> get steps => [
    if (withPlan) FirstStep.plan,
    FirstStep.list,
    FirstStep.pantry,
    if (withTasks) FirstStep.tasks,
    if (withInvite) FirstStep.invite,
  ];

  int get doneCount => steps.where(done.contains).length;

  /// La tarjeta sale mientras quede algo y no se haya cerrado.
  bool get showCard => !off && doneCount < steps.length;

  /// Las pistas acompañan a la tarjeta: al cerrarla, tampoco pistas.
  bool showHint(String tab) => !off && !hints.contains(tab);

  FirstStepsState copyWith({
    Set<FirstStep>? done,
    Set<String>? hints,
    bool? off,
  }) => FirstStepsState(
    withInvite: withInvite,
    withPlan: withPlan,
    withTasks: withTasks,
    done: done ?? this.done,
    hints: hints ?? this.hints,
    off: off ?? this.off,
  );

  String encode() => jsonEncode({
    'invite': withInvite,
    'plan': withPlan,
    'tasks': withTasks,
    'done': [for (final s in done) s.name],
    'hints': hints.toList(),
    'off': off,
  });

  static FirstStepsState? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final m = jsonDecode(raw) as Map;
      return FirstStepsState(
        withInvite: m['invite'] == true,
        withPlan: m['plan'] != false,
        withTasks: m['tasks'] == true,
        done: {
          for (final s in (m['done'] as List? ?? const []))
            for (final f in FirstStep.values)
              if (f.name == s) f,
        },
        hints: {for (final h in (m['hints'] as List? ?? const [])) '$h'},
        off: m['off'] == true,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Guarda y avisa de los cambios de [FirstStepsState]. Sin estado (cuentas
/// de antes) no sale nada.
class FirstSteps {
  FirstSteps._();

  static const storageKey = 'first_steps';
  static final state = ValueNotifier<FirstStepsState?>(null);

  static Future<void> load() async {
    try {
      state.value = FirstStepsState.decode(
        await OfflineProvider.instance.store.read(storageKey),
      );
    } catch (_) {}
  }

  /// La empieza el cuestionario al aplicarse en una casa nueva.
  static Future<void> start({
    required bool withInvite,
    bool withPlan = true,
    bool withTasks = false,
  }) => _save(
    FirstStepsState(
      withInvite: withInvite,
      withPlan: withPlan,
      withTasks: withTasks,
    ),
  );

  /// Mientras dura el minitour: pasar por una pestaña no es haberla visto.
  static bool paused = false;

  static Future<void> mark(FirstStep step) async {
    if (paused) return;
    final s = state.value;
    if (s == null || s.done.contains(step)) return;
    await _save(s.copyWith(done: {...s.done, step}));
  }

  /// true si toca enseñar la pista de [tab] (y la da por vista).
  static Future<bool> takeHint(String tab) async {
    final s = state.value;
    if (s == null || !s.showHint(tab)) return false;
    await _save(s.copyWith(hints: {...s.hints, tab}));
    return true;
  }

  static Future<void> dismiss() async {
    final s = state.value;
    if (s != null) await _save(s.copyWith(off: true));
  }

  static Future<void> _save(FirstStepsState s) async {
    state.value = s;
    try {
      await OfflineProvider.instance.store.write(storageKey, s.encode());
    } catch (_) {
      // Sin guardado local solo se pierde el progreso de la guía.
    }
  }
}
