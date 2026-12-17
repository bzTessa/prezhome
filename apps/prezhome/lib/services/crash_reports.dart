import 'dart:io' show Platform;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Informes de fallos (Firebase Crashlytics, proyecto prezhome-da083).
///
/// Solo Android y solo en la versión release: en iPhone Firebase aún no está
/// configurado y en depuración los errores ya salen por consola. No retrasa
/// el arranque: Firebase se inicia en segundo plano y los errores de antes
/// de estar listo se tratan como siempre. No se manda correo ni nombre.
class CrashReports {
  static bool get supported => !kIsWeb && Platform.isAndroid && kReleaseMode;

  static FirebaseCrashlytics? _crashlytics;

  static void start() {
    if (!supported) return;
    final previous = FlutterError.onError;
    FlutterError.onError = (details) {
      final c = _crashlytics;
      if (c == null) {
        previous?.call(details);
      } else {
        c.recordFlutterFatalError(details);
      }
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      final c = _crashlytics;
      if (c == null) return false;
      c.recordError(error, stack, fatal: true);
      return true;
    };
    _init();
  }

  static Future<void> _init() async {
    try {
      if (Firebase.apps.isEmpty) await Firebase.initializeApp();
      final c = FirebaseCrashlytics.instance;
      await c.setCrashlyticsCollectionEnabled(true);
      _crashlytics = c;
    } catch (e) {
      debugPrint('CrashReports: $e');
    }
  }
}
