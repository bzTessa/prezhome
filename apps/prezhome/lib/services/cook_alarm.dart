import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:timezone/timezone.dart' as tz;

import '../l10n/l10n.dart';
import 'reminders.dart';

/// El sonido de los temporizadores del modo cocina. Se programa como aviso
/// del móvil, así suena también con la pantalla bloqueada o en otra app; en
/// Android, además, la cuenta atrás se ve en la barra de avisos.
class CookAlarm {
  /// Los avisos de cocina van a partir de este id; [Reminders] no los toca.
  static const firstId = 900000;
  static const _countdown = 100000;
  static const kind = 'cook';

  static bool get _android => defaultTargetPlatform == TargetPlatform.android;
  static bool _allowed = false;

  static int newId() =>
      firstId + DateTime.now().millisecondsSinceEpoch ~/ 10 % _countdown;

  static NotificationDetails _ring() => NotificationDetails(
    android: AndroidNotificationDetails(
      'cook_alarm',
      appL10n.cmTimer,
      importance: Importance.max,
      priority: Priority.max,
      category: AndroidNotificationCategory.alarm,
      audioAttributesUsage: AudioAttributesUsage.alarm,
      sound: const UriAndroidNotificationSound(
        'content://settings/system/alarm_alert',
      ),
      // FLAG_INSISTENT: repite hasta que se atiende, dos minutos como mucho.
      additionalFlags: Int32List.fromList([4]),
      timeoutAfter: 120000,
      // Programado y a la vez con la app abierta: suena una sola vez.
      onlyAlertOnce: true,
    ),
    iOS: const DarwinNotificationDetails(
      presentSound: true,
      interruptionLevel: InterruptionLevel.active,
    ),
  );

  /// Programa el aviso para [end]. No lanza: sin permiso, el temporizador
  /// sigue en pantalla y [ring] lo dice en voz alta.
  static Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime end,
  }) async {
    if (kIsWeb) return;
    try {
      final plugin = await Reminders.plugin();
      _allowed = await Reminders.allowed();
      if (!_allowed) return;
      await plugin.zonedSchedule(
        id: id,
        scheduledDate: tz.TZDateTime.from(end, tz.UTC),
        title: title,
        body: body,
        notificationDetails: _ring(),
        payload: kind,
        androidScheduleMode: await exact()
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
      );
      if (!_android) return;
      await plugin.show(
        id: id + _countdown,
        title: body,
        body: null,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'cook_countdown',
            appL10n.cmTimerRunning,
            importance: Importance.low,
            priority: Priority.low,
            ongoing: true,
            onlyAlertOnce: true,
            when: end.millisecondsSinceEpoch,
            usesChronometer: true,
            chronometerCountDown: true,
            timeoutAfter: end.difference(DateTime.now()).inMilliseconds,
          ),
        ),
        payload: kind,
      );
    } catch (e) {
      debugPrint('CookAlarm.schedule: $e');
    }
  }

  /// Ha acabado con la app abierta. En iOS el aviso programado ya suena solo.
  static Future<void> ring({
    required int id,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    try {
      if (!_allowed) {
        final tts = FlutterTts();
        await tts.setLanguage(appL10n.localeName);
        await tts.speak(title);
        return;
      }
      if (!_android) return;
      final plugin = await Reminders.plugin();
      await plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: _ring(),
        payload: kind,
      );
    } catch (e) {
      debugPrint('CookAlarm.ring: $e');
    }
  }

  static Future<void> cancel(int id) async {
    if (kIsWeb) return;
    try {
      final plugin = await Reminders.plugin();
      await plugin.cancel(id: id);
      if (_android) await plugin.cancel(id: id + _countdown);
    } catch (e) {
      debugPrint('CookAlarm.cancel: $e');
    }
  }

  static Future<AndroidFlutterLocalNotificationsPlugin?>
  _androidPlugin() async => (await Reminders.plugin())
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  /// Si Android deja que suene a la hora justa con el móvil bloqueado.
  static Future<bool> exact() async {
    if (kIsWeb || !_android) return true;
    try {
      return await (await _androidPlugin())?.canScheduleExactNotifications() ??
          true;
    } catch (_) {
      return true;
    }
  }

  static Future<void> askExact() async {
    try {
      await (await _androidPlugin())?.requestExactAlarmsPermission();
    } catch (_) {}
  }
}
