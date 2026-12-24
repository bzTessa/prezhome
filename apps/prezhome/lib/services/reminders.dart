import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/timezone.dart' as tz;

import '../models/inventory_item.dart';
import '../models/kid_school.dart';
import '../models/peques_guide.dart';
import '../models/meal_plan_entry.dart';
import '../models/nutrition_profile.dart';
import '../models/recipe.dart';
import '../models/task.dart';
import 'calendar_sync.dart';
import 'cook_alarm.dart';
import '../models/home_extras.dart';
import 'file_local_store.dart';
import 'home_extras.dart';
import 'home_people.dart';
import 'school_sandwiches.dart';
import 'medicines.dart';
import '../models/medicine.dart';
import 'plan_prefs.dart';
import 'plan_prep.dart';
import 'streak.dart';
import '../l10n/l10n.dart';

/// [kind] es una clave de [Reminders.kinds]: decide el canal del aviso y a
/// qué pestaña lleva al tocarlo.
typedef Reminder = ({DateTime at, String title, String body, String kind});

/// Avisos del móvil programados en el propio dispositivo, sin servidor:
/// tareas con hora, lo que hay que sacar del congelador o cocinar mañana,
/// productos que caducan y la racha. Cada vez que la app
/// pasa a segundo plano se borran y se vuelven a programar los de los
/// próximos días con lo último que hay en la base de datos.
///
/// shortcut: si la persona no abre la app en una semana se queda sin avisos
/// (y no se entera de lo que añada otra persona del hogar hasta abrirla); si
/// hace falta, pasar a push remoto (FCM/APNs) desde Supabase.
class Reminders {
  /// Nombre de cada uno: l10n.remKind.
  static const kinds = [
    'tasks',
    'notes',
    'kitchen',
    'expiry',
    'house',
    'meds',
    'streak',
  ];

  /// Tipo del aviso que la persona acaba de tocar; el shell lo consume para
  /// abrir la pestaña que toca y lo vuelve a poner a null.
  static final opened = ValueNotifier<String?>(null);

  /// Tipos de aviso que la persona apagó (por defecto, todos encendidos).
  static final off = ValueNotifier<Set<String>>({});
  static final _store = FileLocalStore(folderName: 'settings');
  static const _key = 'reminders_off';
  static const _days = 7;
  // iOS no guarda más de 64 avisos pendientes por app.
  static const _max = 60;

  static final _plugin = FlutterLocalNotificationsPlugin();
  static Future<bool?>? _ready;

  static Future<void> load() async {
    try {
      final raw = await _store.read(_key);
      if (raw != null) off.value = {...(jsonDecode(raw) as List).cast()};
    } catch (_) {}
  }

  static Future<void> setOn(String kind, bool on) async {
    off.value = on ? ({...off.value}..remove(kind)) : {...off.value, kind};
    try {
      await _store.write(_key, jsonEncode(off.value.toList()));
    } catch (_) {}
  }

  /// El plugin ya preparado, para [CookAlarm].
  static Future<FlutterLocalNotificationsPlugin> plugin() async {
    await _init();
    return _plugin;
  }

  static Future<bool> allowed() => _allowed();

  static Future<bool?> _init() => _ready ??= _initialize();

  static Future<bool?> _initialize() async {
    final ok = await _plugin.initialize(
      settings: _settings,
      onDidReceiveNotificationResponse: (r) => opened.value = r.payload,
    );
    // La app estaba cerrada y se abrió tocando un aviso.
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      opened.value = launch!.notificationResponse?.payload;
    }
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    // Antes había un solo canal para todo; ahora cada tipo tiene el suyo.
    await android?.deleteNotificationChannel(channelId: 'recordatorios');
    // El canal de los avisos de casa tiene que existir antes del primer push
    // con la app cerrada; si no, Android lo mete en "Otros" y sin sonar.
    await android?.createNotificationChannel(
      AndroidNotificationChannel(
        _household,
        appL10n.pushChannel,
        importance: Importance.high,
      ),
    );
    return ok;
  }

  static const _settings = InitializationSettings(
    // Silueta blanca: el icono de la app a color sale como un cuadrado.
    android: AndroidInitializationSettings('ic_notification'),
    // El permiso se pide en [sync], no al arrancar.
    iOS: DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    ),
  );

  static const _brand = Color(0xFFD85A32);
  static const _household = 'household';

  static NotificationDetails _details(Reminder r) => NotificationDetails(
    android: AndroidNotificationDetails(
      r.kind,
      appL10n.remKind(r.kind),
      color: _brand,
      // El texto entero al desplegar, no cortado en una línea.
      styleInformation: BigTextStyleInformation(r.body),
      category: r.kind == 'tasks' || r.kind == 'meds'
          ? AndroidNotificationCategory.reminder
          : AndroidNotificationCategory.recommendation,
      // Las tomas no se leen con el móvil bloqueado.
      visibility: r.kind == 'meds' ? NotificationVisibility.private : null,
    ),
    iOS: DarwinNotificationDetails(threadIdentifier: r.kind),
  );

  /// Aviso inmediato (p. ej. un push de alguien de casa con la app abierta,
  /// que Android no pinta solo). [open] es lo que recibe [opened] al tocarlo.
  static Future<void> showNow({
    required int id,
    required String title,
    required String body,
    required String open,
  }) async {
    try {
      await _init();
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _household,
            appL10n.pushChannel,
            color: _brand,
            importance: Importance.high,
            priority: Priority.high,
            styleInformation: BigTextStyleInformation(body),
          ),
          iOS: const DarwinNotificationDetails(threadIdentifier: _household),
        ),
        payload: open,
      );
    } catch (e) {
      debugPrint('reminders.showNow: $e');
    }
  }

  static Future<void>? _running;

  /// Vuelve a programar los avisos. No lanza.
  static Future<void> sync(SupabaseClient client) {
    if (kIsWeb) return Future.value();
    return _running ??= _sync(client).whenComplete(() => _running = null);
  }

  /// Quita todos los avisos (al cerrar sesión).
  static Future<void> clear() async {
    if (kIsWeb) return;
    try {
      await _init();
      await _plugin.cancelAll();
    } catch (e) {
      debugPrint('Reminders.clear error: $e');
    }
  }

  static Future<void> _sync(SupabaseClient client) async {
    final user = client.auth.currentUser;
    if (user == null) return;
    try {
      await _init();
      final list = off.value.length == kinds.length
          ? const <Reminder>[]
          : await _load(client, user.id);
      if (list.isNotEmpty && !await _allowed()) return;
      // Solo los programados: los avisos que ya están en la barra (también
      // los de casa) se quedan hasta que la persona los quite.
      // Los temporizadores de cocina en marcha tampoco se tocan.
      for (final p in await _plugin.pendingNotificationRequests()) {
        if (p.id < CookAlarm.firstId) await _plugin.cancel(id: p.id);
      }
      for (final (i, r) in list.indexed) {
        await _plugin.zonedSchedule(
          id: i,
          scheduledDate: tz.TZDateTime.from(r.at, tz.UTC),
          title: r.title,
          body: r.body,
          notificationDetails: _details(r),
          payload: r.kind,
          // Sin hora exacta: no hace falta el permiso de alarmas de Android.
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (e) {
      debugPrint('Reminders error: $e');
    }
  }

  static Future<bool> _allowed() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(alert: true, sound: true) ?? false;
  }

  static Future<List<Reminder>> _load(SupabaseClient client, String uid) async {
    final skip = off.value;
    final profile = await client
        .from('profiles')
        .select()
        .eq('id', uid)
        .maybeSingle();
    final homeId = profile?['home_id'] as String?;
    if (homeId == null) return const [];
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    String day(DateTime d) => d.toIso8601String().split('T').first;

    var tasks = <HomeTask>[];
    if (!skip.contains('tasks')) {
      final res = await client
          .from('tasks')
          .select()
          .eq('home_id', homeId)
          .eq('is_done', false)
          .not('due_time', 'is', null);
      tasks = [
        for (final t in res as List)
          if (t['assigned_to'] == null || t['assigned_to'] == uid)
            HomeTask.fromMap(t),
      ];
    }
    var items = <InventoryItem>[];
    if (!skip.contains('expiry')) {
      final res = await client
          .from('inventory_items')
          .select()
          .eq('home_id', homeId)
          .gt('quantity', 0)
          .gte('expiration_date', day(today))
          .lte('expiration_date', day(today.add(const Duration(days: _days))));
      items = [for (final r in res as List) InventoryItem.fromMap(r)];
    }
    var defrost = <DateTime, List<String>>{};
    var cookDays = <DateTime, int>{};
    if (!skip.contains('kitchen')) {
      (defrost, cookDays) = await _kitchen(
        client,
        homeId,
        today,
        batch: NutritionProfile.fromMap(profile!).isMealPrep,
      );
    }
    var notes = <({DateTime at, String text})>[];
    if (!skip.contains('notes')) {
      final res = await client
          .from('inbox_notes')
          .select('text, remind_at')
          .eq('user_id', uid)
          .gte('remind_at', now.toUtc().toIso8601String())
          .lte(
            'remind_at',
            today.add(const Duration(days: _days)).toUtc().toIso8601String(),
          );
      notes = [
        for (final r in res as List)
          if (DateTime.tryParse(r['remind_at'].toString()) case final at?)
            (at: at.toLocal(), text: r['text'].toString()),
      ];
    }
    var house = <Reminder>[];
    away = null;
    if (!skip.contains('house')) {
      try {
        house = await _house(client, homeId, today);
      } catch (_) {}
    }
    if (!skip.contains('house')) {
      try {
        house = [...house, ...await _kids(client, homeId, now)];
      } catch (_) {}
    }
    var doses = <Reminder>[];
    if (!skip.contains('meds')) {
      try {
        doses = await _doses(client, homeId, now);
      } catch (_) {}
    }
    final streak = skip.contains('streak') ? null : await Streak.load(client);
    return plan(
      house: [...house, ...doses],
      notes: notes,
      tasks: tasks,
      items: items,
      streak: streak,
      now: now,
      defrost: defrost,
      cookDays: cookDays,
    );
  }

  /// Tomas de medicinas: solo los avisos de esta persona (RLS), a su hora.
  static Future<List<Reminder>> _doses(
    SupabaseClient client,
    String homeId,
    DateTime now,
  ) async {
    final svc = Medicines(client);
    final reminders = await svc.reminders(homeId);
    if (reminders.isEmpty) return const [];
    final meds = await svc.list(homeId);
    return [
      for (final d in doseSchedule(reminders, meds, now: now, days: _days))
        (
          at: d.at,
          title: appL10n.medNotifTitle(d.name),
          body: d.dose ?? appL10n.medNotifBody,
          kind: 'meds',
        ),
    ];
  }

  /// Mascotas y facturas, si el hogar las tiene encendidas: a las 10:00 del
  /// día que toca un cuidado, 3 días antes de que se acabe la comida y el
  /// día de aviso antes de renovar un contrato.
  static Future<List<Reminder>> _house(
    SupabaseClient client,
    String homeId,
    DateTime today,
  ) async {
    final svc = HomeExtras(client);
    final on = await svc.load(homeId);
    final out = <Reminder>[];
    DateTime at(DateTime d) => DateTime(d.year, d.month, d.day, 10);
    if (on.contains(HomeExtra.pets)) {
      final pets = await svc.pets(homeId);
      final byId = {for (final p in pets) p.id: p};
      for (final c in await svc.care(homeId)) {
        final pet = byId[c.petId], d = c.nextDue;
        if (pet == null || d == null) continue;
        out.add((
          at: at(d),
          title: appL10n.remCare(c.title, pet.name),
          body: appL10n.remCareBody,
          kind: 'house',
        ));
      }
      for (final p in pets) {
        final d = p.foodRunsOut;
        if (d == null) continue;
        out.add((
          at: at(d.subtract(const Duration(days: 3))),
          title: appL10n.remFood(p.name),
          body: appL10n.remFoodBody(p.foodName!),
          kind: 'house',
        ));
      }
    }
    if (on.contains(HomeExtra.bills)) {
      for (final b in await svc.bills(homeId)) {
        final r = b.nextRenewal(today);
        if (r == null) continue;
        final what = [
          appL10n.billKind(b.kind),
          if ((b.company ?? '').isNotEmpty) b.company!,
        ].join(' · ');
        out.add((
          at: at(r.subtract(Duration(days: b.noticeDays))),
          title: appL10n.remRenewal(what, '${r.day}/${r.month}'),
          body: appL10n.remRenewalBody,
          kind: 'house',
        ));
      }
    }
    if (on.contains(HomeExtra.car)) {
      final cars = {for (final c in await svc.cars(homeId)) c.id: c};
      for (final c in await svc.carCare(homeId)) {
        final car = cars[c.carId], d = c.nextDue;
        if (car == null || d == null) continue;
        out.add((
          at: at(d),
          title: appL10n.remCare(c.title, car.name),
          body: appL10n.remCarBody,
          kind: 'house',
        ));
        // La ITV y el taller hay que pedirlos con tiempo: también una
        // semana antes.
        if (c.kind == 'itv' || c.kind == 'service') {
          out.add((
            at: at(d.subtract(const Duration(days: 7))),
            title: appL10n.remCarSoon(c.title, car.name),
            body: appL10n.remCarSoonBody,
            kind: 'house',
          ));
        }
      }
    }
    if (on.contains(HomeExtra.guests)) {
      for (final e in await svc.events(homeId)) {
        final eve = e.onDate.subtract(const Duration(days: 1));
        out.add((
          at: DateTime(eve.year, eve.month, eve.day, 19),
          title: appL10n.remGuests(e.title),
          body: appL10n.remGuestsBody(e.people),
          kind: 'house',
        ));
      }
    }
    if (on.contains(HomeExtra.trips)) {
      final t = await svc.trip(homeId);
      if (t != null) {
        final eve = t.from.subtract(const Duration(days: 1));
        out.add((
          at: DateTime(eve.year, eve.month, eve.day, 20),
          title: appL10n.remTripTomorrow,
          body: appL10n.remTripTomorrowBody,
          kind: 'house',
        ));
        out.add((
          at: DateTime(t.until.year, t.until.month, t.until.day, 10),
          title: appL10n.remTripBack,
          body: appL10n.remTripBackBody,
          kind: 'house',
        ));
        away = t;
      }
    }
    // Papeles: 60 días antes de caducar, para pedir cita con tiempo.
    for (final doc in await svc.documents(homeId)) {
      final d = doc.until;
      out.add((
        at: at(d.subtract(const Duration(days: 60))),
        title: appL10n.remDoc(doc.title, '${d.day}/${d.month}/${d.year}'),
        body: appL10n.remDocBody,
        kind: 'house',
      ));
    }
    final until = today.add(const Duration(days: _days));
    return [
      for (final r in out)
        if (r.at.isBefore(until)) r,
    ];
  }

  /// Peques: bocadillo del congelador y extraescolares.
  static Future<List<Reminder>> _kids(
    SupabaseClient client,
    String homeId,
    DateTime now,
  ) async {
    final svc = HomePeople(client);
    final kids = PequesGuide.kidsOf(await svc.loadPeople(homeId), now);
    if (kids.isEmpty) return const [];
    final schools = await svc.schools(homeId);
    final byName = {
      for (final k in kids)
        if (schools[k.id] case final s? when !s.isEmpty) k.name: s,
    };
    if (byName.isEmpty) return const [];
    var frozen = 0;
    if (byName.values.any((s) => s.snack.isNotEmpty)) {
      final rows = await client
          .from('inventory_items')
          .select()
          .eq('home_id', homeId)
          .eq('category', 'Congelador')
          .gt('quantity', 0);
      frozen = SchoolSandwiches.count([
        for (final r in rows as List) InventoryItem.fromMap(r),
      ]);
    }
    return kidReminders(byName, frozen: frozen, now: now);
  }

  /// Avisos de los peques de los próximos días: a las 7:30, sacar el
  /// bocadillo (mientras queden en el congelador) y, una hora antes, cada
  /// extraescolar con lo que hay que llevar. Lógica pura.
  @visibleForTesting
  static List<Reminder> kidReminders(
    Map<String, KidSchool> kids, {
    required int frozen,
    required DateTime now,
  }) {
    final out = <Reminder>[];
    var left = frozen;
    String names(List<String> n) => n.length < 2
        ? n.join()
        : appL10n.listAnd(n.take(n.length - 1).join(', '), n.last);
    for (var i = 0; i < _days; i++) {
      final day = DateTime(now.year, now.month, now.day + i);
      final who = [
        for (final e in kids.entries)
          if (e.value.takesSandwich(day)) e.key,
      ].take(left).toList();
      if (who.isNotEmpty) {
        left -= who.length;
        out.add((
          at: DateTime(day.year, day.month, day.day, 7, 30),
          title: appL10n.remSandwich(names(who)),
          body: appL10n.remSandwichBody,
          kind: 'house',
        ));
      }
      for (final e in kids.entries) {
        for (final a in e.value.activitiesOn(day)) {
          final m = a.minutes;
          if (m == null) continue;
          out.add((
            at: DateTime(day.year, day.month, day.day, 0, m - 60),
            title: appL10n.kidActivityLine(a.name, e.key, a.time!),
            body: a.bring == null
                ? appL10n.kidActivitiesTitle
                : appL10n.remActivityBody(a.bring!),
            kind: 'house',
          ));
        }
      }
    }
    return [
      for (final r in out)
        if (r.at.isAfter(now)) r,
    ];
  }

  /// Viaje en curso o próximo (lo rellena [_house]): esos días no se avisa
  /// de cocinar, descongelar, caducidades ni racha.
  static AwayTrip? away;

  /// Platos del plan que salen del congelador cada día de la semana que
  /// viene y, cocinando en lote, los días de cocina con sus raciones.
  static Future<(Map<DateTime, List<String>>, Map<DateTime, int>)> _kitchen(
    SupabaseClient client,
    String homeId,
    DateTime today, {
    required bool batch,
  }) async {
    String day(DateTime d) => d.toIso8601String().split('T').first;
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final res = await client
        .from('meal_plan_entries')
        .select('*, recipes(*)')
        .eq('home_id', homeId)
        .gte('plan_date', day(monday))
        .lt('plan_date', day(monday.add(const Duration(days: 14))));
    final entries = <MealPlanEntry>[];
    final recipes = <String, Recipe>{};
    for (final row in res as List) {
      entries.add(MealPlanEntry.fromMap(row));
      final rec = row['recipes'];
      if (rec is Map<String, dynamic>) {
        try {
          final r = Recipe.fromMap(rec);
          recipes[r.id] = r;
        } catch (_) {}
      }
    }
    final defrost = <DateTime, List<String>>{};
    for (final e in entries) {
      final title = recipes[e.recipeId]?.title;
      if (!e.fromFreezer || e.skipped || title == null) continue;
      final d = DateTime(e.date.year, e.date.month, e.date.day);
      if (!d.isAfter(today)) continue;
      final names = defrost[d] ??= [];
      if (!names.contains(title)) names.add(title);
    }
    final cookDays = <DateTime, int>{};
    if (batch) {
      final prefs = PlanPrefs.current.value;
      for (final week in [monday, monday.add(const Duration(days: 7))]) {
        final prep = prepPlanForWeek(
          entries: entries,
          recipesById: recipes,
          weekStart: week,
          energyLevel: prefs.energy,
          dayLoads: prefs.dayLoads,
        );
        for (final c in prep.cookingDays) {
          final d = DateTime(c.date.year, c.date.month, c.date.day);
          if (d.isAfter(today)) cookDays[d] = c.totalServings;
        }
      }
    }
    return (defrost, cookDays);
  }

  /// Los avisos de los próximos días, del más cercano al más lejano.
  static List<Reminder> plan({
    required List<HomeTask> tasks,
    required List<InventoryItem> items,
    required Streak? streak,
    required DateTime now,
    Map<DateTime, List<String>> defrost = const {},
    Map<DateTime, int> cookDays = const {},
    List<({DateTime at, String text})> notes = const [],
    List<Reminder> house = const [],
  }) {
    final today = DateTime(now.year, now.month, now.day);
    final until = today.add(const Duration(days: _days));
    final out = <Reminder>[...house];

    // Tareas a la misma hora, en un solo aviso.
    final byTime = <DateTime, List<String>>{};
    for (final e in CalendarSync.taskEvents(tasks, today, until)) {
      (byTime[e.start] ??= []).add(e.title);
    }
    byTime.forEach((at, titles) {
      out.add((
        at: at,
        title: titles.length == 1
            ? appL10n.remTaskOne(titles.first)
            : appL10n.remTaskMany(titles.length),
        body: titles.length == 1
            ? appL10n.remTaskOneBody
            : appL10n.remTaskManyBody(_list(titles)),
        kind: 'tasks',
      ));
    });

    // Apuntes de la bandeja con aviso: a la hora que eligió la persona.
    for (final n in notes) {
      out.add((
        at: n.at,
        title: n.text,
        body: appL10n.remNoteBody,
        kind: 'notes',
      ));
    }

    // Un aviso por día, a las 10:00 del día anterior a caducar.
    final byDay = <DateTime, List<String>>{};
    for (final i in items) {
      final d = i.expirationDate;
      if (d == null) continue;
      (byDay[DateTime(d.year, d.month, d.day)] ??= []).add(i.name);
    }
    byDay.forEach((d, names) {
      out.add((
        at: DateTime(d.year, d.month, d.day - 1, 10),
        title: names.length == 1
            ? appL10n.remExpiryOne(names.first)
            : appL10n.remExpiryMany(names.length),
        body:
            '${names.length == 1 ? '' : '${_list(names)}. '}'
            '${appL10n.remExpiryBody}',
        kind: 'expiry',
      ));
    });

    // La noche antes, que es cuando hay que hacerlo: sacar del congelador a
    // las 21:30 y cocinar en lote a las 20:30 (para mirar si falta algo).
    defrost.forEach((d, names) {
      out.add((
        at: DateTime(d.year, d.month, d.day - 1, 21, 30),
        title: names.length == 1
            ? appL10n.remDefrostOne(names.first)
            : appL10n.remDefrostMany(names.length),
        body:
            '${names.length == 1 ? '' : '${_list(names)}. '}'
            '${appL10n.remDefrostBody}',
        kind: 'kitchen',
      ));
    });
    cookDays.forEach((d, servings) {
      out.add((
        at: DateTime(d.year, d.month, d.day - 1, 20, 30),
        title: appL10n.remBatchTomorrow,
        body: appL10n.remBatchTomorrowBody(servings),
        kind: 'kitchen',
      ));
    });

    // A las 20:00 de hoy (si aún no cuenta) y de los dos días siguientes,
    // con un texto distinto cada día para que no canse.
    if (streak != null && streak.days > 0) {
      final next = streak.doneToday ? streak.days : streak.days + 1;
      final texts = [
        Streak.milestones.contains(next)
            ? (appL10n.remStreakMilestone(next), appL10n.remStreakMilestoneBody)
            : (appL10n.remStreakDays(streak.days), appL10n.remStreakDaysBody),
        (appL10n.remHowIsHome, appL10n.remHowIsHomeBody),
        (appL10n.remStreakAlive, appL10n.remStreakAliveBody),
      ];
      for (var i = streak.doneToday ? 1 : 0; i < 3; i++) {
        out.add((
          at: DateTime(today.year, today.month, today.day + i, 20),
          title: texts[i].$1,
          body: texts[i].$2,
          kind: 'streak',
        ));
      }
    }

    // De viaje, solo los avisos de la casa y los apuntes.
    final trip = away;
    if (trip != null) {
      out.removeWhere(
        (r) =>
            r.kind != 'house' &&
            r.kind != 'meds' &&
            r.kind != 'notes' &&
            r.kind != 'tasks' &&
            trip.covers(r.at),
      );
    }
    return (out.where((r) => r.at.isAfter(now)).toList()
          ..sort((a, b) => a.at.compareTo(b.at)))
        .take(_max)
        .toList();
  }

  /// "a, b y c"; con más de 4, "a, b, c, d y 3 más".
  static String _list(List<String> names) {
    final shown = names.take(4).toList();
    final rest = names.length - shown.length;
    if (rest > 0) return appL10n.listMore(shown.join(', '), rest);
    if (shown.length == 1) return shown.first;
    return appL10n.listAnd(
      shown.sublist(0, shown.length - 1).join(', '),
      shown.last,
    );
  }
}
