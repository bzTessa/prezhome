import 'package:flutter/foundation.dart';

import '../services/file_local_store.dart';

/// Apariencia elegida en Ajustes. Por defecto, clara.
enum AppThemeMode {
  claro('Claro'),
  oscuro('Oscuro'),
  sistema('Sistema');

  const AppThemeMode(this.label);
  final String label;
}

/// Estilo visual de la app. "Cocina cálida" (crema, paneles blancos y
/// terracota para actuar) es el de ahora; "Clásico" es el de antes.
enum AppLook { calida, clasica }

/// Guarda la apariencia en el dispositivo y avisa al cambiarla.
class ThemePreference {
  static final mode = ValueNotifier<AppThemeMode>(AppThemeMode.claro);
  static final _store = FileLocalStore(folderName: 'settings');
  static const _key = 'theme_mode';
  static final look = ValueNotifier<AppLook>(AppLook.calida);
  static const _lookKey = 'app_look';

  /// Dibujos y gato en las pantallas del día a día. Sin ellos, el estilo
  /// cálido es más sobrio. Por defecto, con dibujos: es como se diseñó en
  /// enero de 2027. Las claves llevan "2" porque la de antes guardaba un
  /// «sin dibujos» que nadie había elegido.
  static final drawings = ValueNotifier<bool>(true);
  static const _drawingsKey = 'daily_drawings_2';

  /// Idioma elegido en Ajustes ('es', 'en'...); null = el del móvil.
  static final language = ValueNotifier<String?>(null);
  static const _languageKey = 'language';

  /// Guarda el estilo en la cuenta (metadatos del usuario), para que al
  /// entrar en otro móvil salga igual. Lo pone main.dart; null en los tests.
  static Future<void> Function(Map<String, dynamic> data)? saveToAccount;

  static const _accountDrawings = 'daily_drawings_2';
  static const _accountLook = 'app_look';

  /// Al entrar: manda lo guardado en la cuenta. Si la cuenta aún no tiene
  /// estilo (se eligió antes de guardarlo allí), se sube el de este móvil.
  static Future<void> fromAccount(Map<String, dynamic>? meta) async {
    final d = meta?[_accountDrawings];
    final l = meta?[_accountLook];
    if (d is bool && d != drawings.value) {
      drawings.value = d;
      try {
        await _store.write(_drawingsKey, d ? 'on' : 'off');
      } catch (_) {}
    }
    final look2 = AppLook.values.where((x) => x.name == l).firstOrNull;
    if (look2 != null && look2 != look.value) {
      look.value = look2;
      try {
        await _store.write(_lookKey, look2.name);
      } catch (_) {}
    }
    if (d is! bool || look2 == null) {
      await _push();
    }
  }

  static Future<void> _push() async {
    try {
      await saveToAccount?.call({
        _accountDrawings: drawings.value,
        _accountLook: look.value.name,
      });
    } catch (_) {}
  }

  static Future<void> load() async {
    try {
      final v = await _store.read(_key);
      mode.value = AppThemeMode.values.firstWhere(
        (m) => m.name == v,
        orElse: () => AppThemeMode.claro,
      );
    } catch (_) {}
    try {
      final v = await _store.read(_lookKey);
      look.value = AppLook.values.firstWhere(
        (m) => m.name == v,
        orElse: () => AppLook.calida,
      );
    } catch (_) {}
    try {
      drawings.value = await _store.read(_drawingsKey) != 'off';
    } catch (_) {}
    try {
      final v = await _store.read(_languageKey);
      language.value = v != null && v.isNotEmpty ? v : null;
    } catch (_) {}
  }

  static Future<void> setLanguage(String? code) async {
    language.value = code;
    try {
      await _store.write(_languageKey, code ?? '');
    } catch (_) {}
  }

  static Future<void> setDrawings(bool on) async {
    drawings.value = on;
    try {
      await _store.write(_drawingsKey, on ? 'on' : 'off');
    } catch (_) {}
    await _push();
  }

  static Future<void> setLook(AppLook l) async {
    look.value = l;
    try {
      await _store.write(_lookKey, l.name);
    } catch (_) {}
    await _push();
  }

  static Future<void> set(AppThemeMode m) async {
    mode.value = m;
    try {
      await _store.write(_key, m.name);
    } catch (_) {}
  }

  /// ¿Toca pintar en oscuro? El onboarding ([forceLight]) siempre va en claro.
  static bool isDark({
    required AppThemeMode mode,
    required bool systemDark,
    required bool forceLight,
  }) {
    if (forceLight) return false;
    return switch (mode) {
      AppThemeMode.claro => false,
      AppThemeMode.oscuro => true,
      AppThemeMode.sistema => systemDark,
    };
  }
}
