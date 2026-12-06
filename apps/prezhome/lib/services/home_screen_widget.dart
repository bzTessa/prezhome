import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

/// Widgets de la pantalla de inicio del móvil (por ahora, Android): Hoy,
/// Compra, Semana de la casa y Apuntar. Guarda los textos ya traducidos y
/// pide al sistema que los repinte. El dibujo está en
/// android/.../TodayWidgetProvider.kt y HomeWidgets.kt.
class HomeScreenWidget {
  HomeScreenWidget._();

  static const _pkg = 'com.example.prezhome';
  static const _android = '$_pkg.TodayWidgetProvider';
  static String? _last;
  static final _lastOther = <String, String>{};

  static bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Guarda [data] y repinta [provider] solo si algo cambió.
  static Future<void> _save(String provider, Map<String, Object?> data) async {
    if (!_supported) return;
    final key = data.values.join('|');
    if (_lastOther[provider] == key) return;
    _lastOther[provider] = key;
    try {
      await Future.wait([
        for (final e in data.entries)
          if (e.value is int)
            HomeWidget.saveWidgetData<int>(e.key, e.value as int)
          else
            HomeWidget.saveWidgetData<String>(e.key, e.value as String?),
      ]);
      await HomeWidget.updateWidget(qualifiedAndroidName: '$_pkg.$provider');
    } catch (_) {
      _lastOther.remove(provider);
    }
  }

  /// Compra: título, «6 por comprar» y las primeras cosas de la lista.
  static Future<void> updateShopping({
    required String title,
    required String count,
    required List<String> items,
  }) => _save('ShoppingWidgetProvider', {
    'ws_title': title,
    'ws_count': count,
    'ws_items': items.isEmpty
        ? null
        : items.take(4).map((i) => '· $i').join('\n'),
  });

  /// Semana de la casa: [days] de lunes a domingo e iniciales de los días.
  static Future<void> updateWeek({
    required String title,
    required String count,
    required List<bool> days,
    required int todayIndex,
    required String letters,
  }) => _save('WeekWidgetProvider', {
    'ww_title': title,
    'ww_count': count,
    'ww_days': days.map((d) => d ? '1' : '0').join(),
    'ww_today': todayIndex,
    'ww_letters': letters,
  });

  /// Apuntar: textos de los dos botones.
  static Future<void> updateCapture({
    required String add,
    required String scan,
  }) => _save('CaptureWidgetProvider', {'wc_add': add, 'wc_scan': scan});

  static Future<void> update({
    required String date,
    String? mealTag,
    String? meal,
    String? line1,
    String? line2,
  }) async {
    if (!_supported) return;
    // Solo si cambia algo: Hoy se repinta a menudo.
    final key = [date, mealTag, meal, line1, line2].join('|');
    if (key == _last) return;
    _last = key;
    try {
      await Future.wait([
        HomeWidget.saveWidgetData<String>('w_date', date),
        HomeWidget.saveWidgetData<String>('w_meal_tag', mealTag),
        HomeWidget.saveWidgetData<String>('w_meal', meal),
        HomeWidget.saveWidgetData<String>('w_line1', line1),
        HomeWidget.saveWidgetData<String>('w_line2', line2),
      ]);
      await HomeWidget.updateWidget(qualifiedAndroidName: _android);
    } catch (_) {
      // Sin widget puesto o sin el plugin (tests): no pasa nada.
      _last = null;
    }
  }
}
