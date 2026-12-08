import 'offline_provider.dart';

/// Minitour de la app: una tarjeta por pestaña sobre la pantalla de verdad.
/// Sale solo una vez en cuentas nuevas (las que tienen «Primeros pasos») y
/// se repite cuando se quiera desde Ajustes > Ayuda.
class AppTour {
  AppTour._();

  static const storageKey = 'app_tour_seen';

  static Future<bool> seen() async {
    try {
      return await OfflineProvider.instance.store.read(storageKey) == '1';
    } catch (_) {
      // Sin guardado local, mejor no insistir.
      return true;
    }
  }

  static Future<void> markSeen() async {
    try {
      await OfflineProvider.instance.store.write(storageKey, '1');
    } catch (_) {}
  }
}
