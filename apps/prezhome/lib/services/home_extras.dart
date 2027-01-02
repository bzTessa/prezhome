import '../utils/calendar_days.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/home_extras.dart';
import '../models/ingredient.dart';
import '../models/shopping_list_item.dart';
import '../models/task.dart';
import '../utils/pantry_ideas.dart';
import '../utils/practical_quantity.dart';
import '../utils/shopping_categories.dart';
import 'count_prefs.dart';
import 'plan_shopping.dart';

/// Lee y guarda los apartados opcionales del hogar (mascotas, facturas…)
/// y lo que toca de ellos.
class HomeExtras {
  HomeExtras(this._client);

  final SupabaseClient _client;

  /// Los apartados encendidos del hogar abierto; Mi hogar y Hoy lo escuchan.
  static final current = ValueNotifier<Set<HomeExtra>>({});

  Future<Set<HomeExtra>> load(String homeId) async {
    final row = await _client
        .from('homes')
        .select('extras')
        .eq('id', homeId)
        .maybeSingle();
    final set = HomeExtra.parse(row?['extras']);
    // Solo avisa si cambia: quien escucha (Casa) vuelve a cargar, y un Set
    // nuevo con lo mismo lo dejaba recargando sin parar.
    if (!setEquals(current.value, set)) current.value = set;
    return set;
  }

  Future<void> set(String homeId, HomeExtra extra, bool on) async {
    final before = current.value;
    final next = on ? {...before, extra} : ({...before}..remove(extra));
    current.value = next;
    try {
      await _client
          .from('homes')
          .update({
            'extras': [
              for (final e in HomeExtra.values)
                if (next.contains(e)) e.id,
            ],
          })
          .eq('id', homeId);
    } catch (_) {
      current.value = before;
      rethrow;
    }
  }

  Future<List<Pet>> pets(String homeId) async {
    final rows = await _client
        .from('pets')
        .select()
        .eq('home_id', homeId)
        .order('created_at', ascending: true);
    return [for (final r in rows as List) Pet.fromMap(r)];
  }

  Future<List<PetCare>> care(String homeId) async {
    final rows = await _client
        .from('pet_care')
        .select()
        .eq('home_id', homeId)
        .order('created_at', ascending: true);
    return [for (final r in rows as List) PetCare.fromMap(r)];
  }

  /// Papeles de la ficha de la casa con fecha de caducidad.
  Future<List<({String title, DateTime until})>> documents(
    String homeId,
  ) async {
    try {
      final rows = await _client
          .from('home_info')
          .select('title, owner, valid_until')
          .eq('home_id', homeId)
          .eq('kind', 'document')
          .not('valid_until', 'is', null);
      return [
        for (final r in rows as List)
          if (DateTime.tryParse(r['valid_until'].toString()) case final d?)
            (
              // Con tres DNI en casa, el aviso dice de quién es.
              title: (r['owner'] ?? '').toString().isEmpty
                  ? r['title'].toString()
                  : '${r['title']} (${r['owner']})',
              until: d,
            ),
      ];
    } catch (_) {
      return const [];
    }
  }

  Future<List<HomeBill>> bills(String homeId) async {
    final rows = await _client
        .from('home_bills')
        .select()
        .eq('home_id', homeId)
        .order('created_at', ascending: true);
    return [for (final r in rows as List) HomeBill.fromMap(r)];
  }

  /// Lo que toca en la casa esta semana, solo de los apartados encendidos.
  Future<List<HouseDue>> due(
    String homeId, {
    DateTime? today,
    int days = 7,
  }) async {
    final on = await load(homeId);
    final docs = await documents(homeId);
    final withPets = on.contains(HomeExtra.pets);
    final withBills = on.contains(HomeExtra.bills);
    final withCar = on.contains(HomeExtra.car);
    final withGuests = on.contains(HomeExtra.guests);
    final r = await Future.wait<List<Object>>([
      withPets ? pets(homeId) : Future.value(<Pet>[]),
      withPets ? care(homeId) : Future.value(<PetCare>[]),
      withBills ? bills(homeId) : Future.value(<HomeBill>[]),
      withCar ? cars(homeId) : Future.value(<Car>[]),
      withCar ? carCare(homeId) : Future.value(<CarCare>[]),
      withGuests ? events(homeId) : Future.value(<GuestEvent>[]),
    ]);
    return houseDue(
      pets: r[0].cast<Pet>(),
      care: r[1].cast<PetCare>(),
      bills: r[2].cast<HomeBill>(),
      cars: r[3].cast<Car>(),
      carCare: r[4].cast<CarCare>(),
      events: r[5].cast<GuestEvent>(),
      documents: docs,
      today: today ?? DateTime.now(),
      days: days,
    );
  }

  Future<void> markCareDone(PetCare c, DateTime on) =>
      _client.from('pet_care').update(c.doneOn(on).toMap()).eq('id', c.id!);

  Future<void> undoCare(PetCare before) =>
      _client.from('pet_care').update(before.toMap()).eq('id', before.id!);

  /// Su comida va a la lista: cuenta los días desde [on].
  Future<void> foodBought(Pet p, DateTime? on) => _client
      .from('pets')
      .update({'food_bought_on': on?.toIso8601String().split('T').first})
      .eq('id', p.id!);

  /// El viaje del hogar, si hay uno sin acabar.
  Future<AwayTrip?> trip(String homeId) async {
    final row = await _client
        .from('homes')
        .select('away_from, away_until, away_checklist')
        .eq('id', homeId)
        .maybeSingle();
    final t = AwayTrip.fromHome(row);
    return t == null || t.isOver(DateTime.now()) ? null : t;
  }

  /// El último viaje del hogar, aunque ya se haya vuelto (para no dar por
  /// atrasado lo que tocaba fuera). Null si no hay o si falla.
  Future<AwayTrip?> lastTrip(String homeId) async {
    try {
      final row = await _client
          .from('homes')
          .select('away_from, away_until, away_checklist')
          .eq('id', homeId)
          .maybeSingle();
      return AwayTrip.fromHome(row);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveTrip(String homeId, AwayTrip? t) => _client
      .from('homes')
      .update(
        t?.toHome() ??
            {'away_from': null, 'away_until': null, 'away_checklist': {}},
      )
      .eq('id', homeId);

  /// Pasa el viaje al plan ya hecho: lo que había esos días queda saltado
  /// (no se compra ni se cocina) y lo que un viaje anterior saltó fuera de
  /// las fechas nuevas vuelve. Devuelve [after] con sus comidas en pausa.
  Future<AwayTrip?> pausePlanForTrip(
    String homeId, {
    AwayTrip? before,
    AwayTrip? after,
  }) async {
    final back = [
      for (final id in before?.paused ?? const <String>[])
        if (after == null || !(after.paused.contains(id))) id,
    ];
    final keep = <String>[];
    if (after != null) {
      final rows = await _client
          .from('meal_plan_entries')
          .select('id, plan_date, skipped')
          .eq('home_id', homeId)
          .gte('plan_date', _d(after.from))
          .lte('plan_date', _d(after.until));
      final mine = {...?before?.paused};
      final pause = <String>[];
      for (final r in rows as List) {
        final id = '${r['id']}';
        if (r['skipped'] != true) {
          pause.add(id);
        } else if (mine.contains(id)) {
          keep.add(id);
        }
      }
      back.removeWhere(keep.contains);
      if (pause.isNotEmpty) {
        await _client
            .from('meal_plan_entries')
            .update({'skipped': true})
            .inFilter('id', pause);
      }
      keep.addAll(pause);
    }
    if (back.isNotEmpty) {
      await _client
          .from('meal_plan_entries')
          .update({'skipped': false})
          .inFilter('id', back);
    }
    return after?.copyWith(paused: keep);
  }

  // ── Invitados ──────────────────────────────────────────────────────────

  static String _d(DateTime d) => d.toIso8601String().split('T').first;

  /// Las comidas con invitados de hoy en adelante (y la última semana).
  Future<List<GuestEvent>> events(String homeId) async {
    final since = DateTime.now().subtract(const Duration(days: 7));
    final rows = await _client
        .from('home_events')
        .select()
        .eq('home_id', homeId)
        .gte('on_date', _d(since))
        .order('on_date', ascending: true);
    return [for (final r in rows as List) GuestEvent.fromMap(r)];
  }

  /// Guarda la comida, pone sus platos en el plan y, si es nueva, crea las
  /// tareas [tasks] (clave → título) en Tareas. Si cambia de día, sus
  /// tareas se mueven con ella.
  Future<GuestEvent> saveEvent(
    GuestEvent e, {
    GuestEvent? before,
    Map<String, String> tasks = const {},
  }) async {
    final uid = _client.auth.currentUser?.id;
    var ev = e;
    if (before == null && tasks.isNotEmpty && uid != null) {
      final rows = await _client
          .from('tasks')
          .insert([
            for (final t in tasks.entries)
              HomeTask(
                id: '',
                homeId: e.homeId,
                title: t.value,
                points: 5,
                effortPoints: 5,
                dueDate: guestTaskDate(t.key, e.onDate),
              ).toInsertMap(createdBy: uid),
          ])
          .select('id');
      ev = ev.copyWith(taskIds: [for (final r in rows as List) '${r['id']}']);
    }
    if (before != null && before.onDate != e.onDate && e.taskIds.isNotEmpty) {
      final shift = calendarDays(before.onDate, e.onDate);
      final rows = await _client
          .from('tasks')
          .select('id, due_date')
          .inFilter('id', e.taskIds)
          .eq('is_done', false);
      for (final r in rows as List) {
        final d = DateTime.tryParse('${r['due_date']}');
        if (d == null) continue;
        final n = _d(d.add(Duration(days: shift)));
        await _client
            .from('tasks')
            .update({'due_date': n, 'next_due': n})
            .eq('id', r['id']);
      }
    }
    final Map<String, dynamic> row;
    if (ev.id == null) {
      row = await _client
          .from('home_events')
          .insert(ev.toMap())
          .select()
          .single();
    } else {
      row = await _client
          .from('home_events')
          .update(ev.toMap())
          .eq('id', ev.id!)
          .select()
          .single();
    }
    final saved = GuestEvent.fromMap(row);
    if (before != null) await _clearPlan(before);
    await putInPlan(saved);
    return saved;
  }

  /// Sus platos, en el plan de ese día y comida, para todos.
  Future<void> putInPlan(GuestEvent e) async {
    if (e.recipeIds.isEmpty) return;
    await _clearSlot(e);
    await _client.from('meal_plan_entries').insert([
      for (var i = 0; i < e.recipeIds.length; i++)
        {
          'home_id': e.homeId,
          'plan_date': _d(e.onDate),
          'meal_type': e.mealType,
          'recipe_id': e.recipeIds[i],
          'servings': e.people,
          'position': i,
        },
    ]);
  }

  Future<void> _clearSlot(GuestEvent e) => _client
      .from('meal_plan_entries')
      .delete()
      .eq('home_id', e.homeId)
      .eq('plan_date', _d(e.onDate))
      .eq('meal_type', e.mealType);

  Future<void> _clearPlan(GuestEvent e) async {
    if (e.recipeIds.isEmpty) return;
    await _client
        .from('meal_plan_entries')
        .delete()
        .eq('home_id', e.homeId)
        .eq('plan_date', _d(e.onDate))
        .eq('meal_type', e.mealType)
        .inFilter('recipe_id', e.recipeIds);
  }

  /// Tras rehacer el plan entre [from] y [to] (sin incluir), vuelve a poner
  /// las comidas con invitados de esos días.
  Future<void> refillPlan(String homeId, DateTime from, DateTime to) async {
    if (!current.value.contains(HomeExtra.guests)) return;
    final rows = await _client
        .from('home_events')
        .select()
        .eq('home_id', homeId)
        .gte('on_date', _d(from))
        .lt('on_date', _d(to));
    for (final r in rows as List) {
      await putInPlan(GuestEvent.fromMap(r));
    }
  }

  /// Anula la comida: quita sus platos del plan y sus tareas sin hacer.
  Future<void> deleteEvent(GuestEvent e) async {
    await _clearPlan(e);
    if (e.taskIds.isNotEmpty) {
      await _client
          .from('tasks')
          .delete()
          .inFilter('id', e.taskIds)
          .eq('is_done', false);
    }
    await _client.from('home_events').delete().eq('id', e.id!);
  }

  /// Manda a la lista lo que falta para sus platos, para [GuestEvent.people]
  /// personas, quitando lo que hay en casa y lo que ya está en la lista.
  /// Devuelve cuántos productos añadió.
  Future<int> eventShopping(GuestEvent e) async {
    if (e.recipeIds.isEmpty) return 0;
    final ids = e.recipeIds.toSet().toList();
    final r = await Future.wait<List<dynamic>>([
      _client.from('recipe_ingredients').select().inFilter('recipe_id', ids),
      _client.from('recipes').select('id, servings').inFilter('id', ids),
      _client
          .from('inventory_items')
          .select('name, quantity, unit, is_staple')
          .eq('home_id', e.homeId),
      _client
          .from('shopping_list_items')
          .select('id, name, quantity, unit')
          .eq('home_id', e.homeId)
          .eq('checked', false),
    ]);
    final byRecipe = <String, List<Ingredient>>{};
    for (final m in r[0]) {
      final map = Map<String, dynamic>.from(m as Map);
      byRecipe
          .putIfAbsent(map['recipe_id'] as String, () => [])
          .add(Ingredient.fromMap(map));
    }
    final base = {
      for (final m in r[1])
        m['id'] as String: (m['servings'] as num?)?.toDouble(),
    };
    final ingredients = [
      for (final id in e.recipeIds)
        ...scaleIngredients(
          byRecipe[id] ?? const [],
          e.people.toDouble(),
          base[id],
        ),
    ];
    final pantry = [
      for (final m in r[2])
        PantryStock(
          name: (m['name'] ?? '').toString(),
          quantity: (m['quantity'] as num?)?.toDouble(),
          unit: m['unit'] as String?,
          isStaple: m['is_staple'] == true,
        ),
    ];
    final inList = [
      for (final m in r[3])
        (
          id: '${m['id']}',
          name: '${m['name'] ?? ''}',
          qty: (m['quantity'] as num?)?.toDouble(),
          unit: m['unit'] as String?,
        ),
    ];
    final lines = shoppingLines(
      planShoppingNeeds(ingredients, pantry),
      modes: await CountPrefs(_client).load(e.homeId),
    );
    // La primera vez suma lo de los invitados a lo que ya hay en la lista;
    // si se vuelve a pulsar, solo añade lo que falte (no suma dos veces).
    final prefs = await SharedPreferences.getInstance();
    const sentKey = 'guest_list_sent';
    final sent = prefs.getStringList(sentKey) ?? const <String>[];
    final merged = mergeIntoList(
      lines,
      inList,
      sumExisting: !sent.contains(e.id),
    );
    final add = [
      for (final l in merged.add)
        ShoppingListItem(
          homeId: e.homeId,
          name: l.name,
          quantity: l.qty,
          unit: l.unit,
          category: defaultCategoryFor(l.name),
        ),
    ];
    for (final u in merged.update) {
      await _client
          .from('shopping_list_items')
          .update({'quantity': u.qty})
          .eq('id', u.id);
    }
    if (add.isNotEmpty) {
      await _client.from('shopping_list_items').insert([
        for (final i in add) i.toInsertMap(),
      ]);
    }
    if (e.id != null && !sent.contains(e.id)) {
      await prefs.setStringList(sentKey, [...sent, e.id!]);
    }
    return add.length + merged.update.length;
  }

  // ── Plantas ────────────────────────────────────────────────────────────

  Future<List<Plant>> plants(String homeId) async {
    final rows = await _client
        .from('plants')
        .select()
        .eq('home_id', homeId)
        .order('created_at', ascending: true);
    return [for (final r in rows as List) Plant.fromMap(r)];
  }

  /// Pone las tareas de riego y abono al día con las plantas: una por
  /// ritmo, con el título que da [title]. Quita las que ya no hacen falta,
  /// también las de [stale] (las de una planta recién borrada).
  Future<void> syncPlantTasks(
    String homeId,
    String Function(PlantTaskGroup g) title, {
    Set<String> stale = const {},
  }) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return;
    final list = await plants(homeId);
    final before = {
      ...stale,
      for (final p in list) ...[?p.waterTaskId, ?p.feedTaskId],
    };
    final alive = <String>{};
    if (before.isNotEmpty) {
      final rows = await _client
          .from('tasks')
          .select('id')
          .inFilter('id', before.toList());
      alive.addAll([for (final r in rows as List) '${r['id']}']);
    }
    final used = <String>{};
    final water = <String, String?>{}, feed = <String, String?>{};
    for (final g in plantTaskGroups(list)) {
      var id = g.taskId;
      if (id != null && (!alive.contains(id) || used.contains(id))) id = null;
      final fields = {
        'title': title(g),
        'recurrence': 'custom_interval',
        'interval_count': g.every,
        'interval_unit': 'day',
      };
      if (id == null) {
        final row = await _client
            .from('tasks')
            .insert(
              HomeTask(
                id: '',
                homeId: homeId,
                title: title(g),
                points: 5,
                effortPoints: 5,
                recurrence: 'custom_interval',
                intervalCount: g.every,
                intervalUnit: 'day',
                dueDate: DateTime.now(),
              ).toInsertMap(createdBy: uid),
            )
            .select('id')
            .single();
        id = '${row['id']}';
      } else {
        await _client.from('tasks').update(fields).eq('id', id);
      }
      used.add(id);
      for (final p in g.plants) {
        (g.action == 'water' ? water : feed)[p.id!] = id;
      }
    }
    for (final p in list) {
      if (p.waterTaskId == water[p.id] && p.feedTaskId == feed[p.id]) continue;
      await _client
          .from('plants')
          .update({'water_task_id': water[p.id], 'feed_task_id': feed[p.id]})
          .eq('id', p.id!);
    }
    final gone = alive.difference(used);
    if (gone.isNotEmpty) {
      await _client.from('tasks').delete().inFilter('id', gone.toList());
    }
  }

  // ── Coche ──────────────────────────────────────────────────────────────

  Future<List<Car>> cars(String homeId) async {
    final rows = await _client
        .from('cars')
        .select()
        .eq('home_id', homeId)
        .order('created_at', ascending: true);
    return [for (final r in rows as List) Car.fromMap(r)];
  }

  Future<List<CarCare>> carCare(String homeId) async {
    final rows = await _client
        .from('car_care')
        .select()
        .eq('home_id', homeId)
        .order('created_at', ascending: true);
    return [for (final r in rows as List) CarCare.fromMap(r)];
  }

  Future<void> markCarCareDone(CarCare c, DateTime on) =>
      _client.from('car_care').update(c.doneOn(on).toMap()).eq('id', c.id!);

  Future<void> undoCarCare(CarCare before) =>
      _client.from('car_care').update(before.toMap()).eq('id', before.id!);
}

/// Lo que una comida aparte (invitados) añade a la lista: si el producto ya
/// está en la lista con la misma unidad, se suma a esa fila (lo de la
/// semana no cubre lo de los invitados); si está sin cantidad, se deja;
/// si no está, o en otra unidad, va como fila nueva.
({
  List<({String id, double qty})> update,
  List<({String name, double? qty, String? unit})> add,
})
mergeIntoList(
  List<({String name, double? qty, String? unit})> lines,
  List<({String id, String name, double? qty, String? unit})> list, {
  bool sumExisting = true,
}) {
  String u(String? x) => (x ?? '').trim().toLowerCase();
  final update = <({String id, double qty})>[];
  final add = <({String name, double? qty, String? unit})>[];
  for (final l in lines) {
    final same = list.where((r) => pantryNameMatches(l.name, r.name)).toList();
    if (same.isEmpty) {
      add.add(l);
      continue;
    }
    // Ya en la lista sin cantidad: quien compra decide cuánto.
    if (!sumExisting) continue;
    // Aceite, sal, especias: con la botella o el bote de la semana basta.
    if (isPantryBasic(l.name) || isCondiment(l.name)) continue;
    if (same.any((r) => r.qty == null) || l.qty == null) continue;
    final row = same.where((r) => u(r.unit) == u(l.unit)).firstOrNull;
    if (row != null) {
      update.add((id: row.id, qty: row.qty! + l.qty!));
    } else {
      add.add(l);
    }
  }
  return (update: update, add: add);
}
