import '../utils/calendar_days.dart';
import 'dart:math' as math;

import '../models/inventory_item.dart';
import '../models/kid_school.dart';
import '../utils/shopping_categories.dart';

/// Qué puede ser cada cosa del congelador en "Mi congelador".
///
/// - `dish`: plato listo (táper), ya existía (`kind = 'dish'`).
/// - `kit`: bolsa para cocinar: crudo y aliñado, se cocina otro día.
/// - `base`, `protein`, `sauce`, `veg`: piezas para montar un táper.
/// - `chopped`: verdura troceada para cocinar (sofrito, picado).
/// - `wrapped`: comida entera envuelta una a una en film o papel de
///   aluminio (burritos, sándwiches, empanadillas); se calienta sin
///   descongelar.
const kFreezerPieceRoles = ['base', 'protein', 'sauce', 'veg'];
const kFreezerRoles = ['kit', 'wrapped', ...kFreezerPieceRoles, 'chopped'];

/// Los tres grupos claros con los que se organiza el congelador en pantalla:
/// - [ready]: comidas preparadas (platos listos y envueltos para calentar).
/// - [semi]: listo para cocinar (marinados, adobos y bolsas en crudo).
/// - [ingredients]: ingredientes y bases (cebolla picada, sofrito, caldos, bases).
enum FreezerGroup { ready, semi, ingredients }

/// Una combinación de piezas para un táper: base + proteína (+ salsa,
/// + verdura). [portions] = cuántos tápers iguales salen.
class FreezerCombo {
  const FreezerCombo({
    required this.base,
    required this.protein,
    this.sauce,
    this.veg,
    required this.portions,
  });

  final InventoryItem base;
  final InventoryItem protein;
  final InventoryItem? sauce;
  final InventoryItem? veg;
  final int portions;

  List<InventoryItem> get parts => [base, protein, ?sauce, ?veg];
}

/// Resumen de "Mi congelador": raciones listas por tipo.
class FreezerSummary {
  const FreezerSummary({
    required this.dishPortions,
    required this.kitPortions,
    required this.comboPortions,
    required this.others,
  });

  final int dishPortions;
  final int kitPortions;

  /// Tápers que se pueden montar con las piezas (base + proteína).
  final int comboPortions;

  /// Productos del congelador que no son de Mi congelador (lo comprado).
  final int others;

  int get total => dishPortions + kitPortions + comboPortions;
}

/// Qué hacer en la sesión de preparar, en orden. La pantalla pone el texto.
enum PrepStepKind {
  /// Empieza por lo que necesita fuego (título, minutos).
  cookFirst,

  /// Pica o tritura toda la verdura de una vez (lista).
  chopAll,

  /// Llena las bolsas de un kit (título, bolsas).
  fillBags,

  /// Envuelve uno a uno (título, unidades).
  wrapEach,

  /// Deja enfriar lo cocinado y repártelo en raciones.
  coolAndPortion,

  /// Aplana y etiqueta: la app apunta las fechas.
  label,
}

class PrepStep {
  const PrepStep(this.kind, [this.title = '', this.number = 0, this.list = '']);
  final PrepStepKind kind;
  final String title;
  final int number;
  final String list;
}

/// Una receta que puede entrar en una sesión de preparar: del hogar
/// ([recipeId]) o del recetario de congelador de la app.
class PrepCandidate {
  const PrepCandidate({
    required this.title,
    required this.role,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.portions,
    this.ingredients = const [],
    this.recipeId,
    this.favorite = false,
    this.bagPortions = 2,
  });

  final String title;
  final String role;

  /// Lo que se tarda con las manos.
  final int prepMinutes;

  /// En un kit, lo que tarda el día que se cocina; en lo demás, el fuego
  /// de la sesión (pasivo: se solapa con lo demás).
  final int cookMinutes;

  /// Raciones que salen.
  final int portions;
  final List<String> ingredients;
  final String? recipeId;
  final bool favorite;

  /// Raciones por bolsa en un kit.
  final int bagPortions;

  bool get isKit => role == 'kit';
  bool get isWrapped => role == 'wrapped';
  int get bags => isKit ? math.max(1, (portions / bagPortions).round()) : 0;
}

/// Lo que sale de una sesión, su tiempo y sus pasos.
class PrepSession {
  const PrepSession({
    required this.picks,
    required this.minutes,
    required this.steps,
  });

  final List<PrepCandidate> picks;
  final int minutes;
  final List<PrepStep> steps;

  bool get isEmpty => picks.isEmpty;
}

class FreezerStock {
  FreezerStock._();

  static bool _hasAny(String name, List<String> words) {
    final n = ' ${normalizeCategoryText(name)} ';
    return words.any(n.contains);
  }

  static const _chopped = [
    'sofrito',
    'picado de verdura',
    'verdura picada',
    'verduras picadas',
    'verdura troceada',
    'verduras troceadas',
    'verdura triturada',
    'cebolla picada',
    'base de verdura',
    ' picad',
    ' trocead',
    ' rallad',
    ' en dados',
    ' en juliana',
    ' en rodajas',
  ];
  static const _kit = [
    ' marinad',
    ' adobad',
    ' macerad',
    ' en bolsa',
    ' para hornear',
    ' para la sarten',
  ];
  static const _meatSauce = [' bolonesa', ' albondiga'];
  static const _wrapped = [
    ' burrito',
    ' bocadillo',
    ' wrap',
    ' sandwich',
    ' empanadilla',
    ' empanada',
    ' quesadilla',
    ' mini pizza',
    ' pizza casera',
  ];
  static const _sauce = [
    ' salsa',
    'tomate frito',
    ' pesto',
    'bechamel',
    ' caldo',
    ' crema de ',
    ' pure de calabaza',
    ' pure de verdura',
  ];
  static const _veg = [
    ' brocoli',
    ' espinaca',
    ' judias verdes',
    ' judia verde',
    ' guisante',
    ' coliflor',
    ' calabacin',
    ' pisto',
    ' menestra',
    ' verduras salteadas',
    ' salteado de verdura',
    ' verdura asada',
    ' verduras asadas',
    ' acelga',
    ' champinon',
    ' setas',
    ' maiz',
    ' edamame',
  ];
  static const _base = [
    ' arroz',
    ' pasta',
    ' macarron',
    ' espagueti',
    ' fideo',
    ' cuscus',
    ' quinoa',
    ' bulgur',
    ' patata cocida',
    ' patatas cocidas',
    ' pure de patata',
    ' boniato',
  ];
  static const _protein = [
    ' pollo',
    ' pavo',
    ' ternera',
    ' cerdo',
    ' carne',
    ' garbanzo',
    ' lenteja',
    ' alubia',
    ' judias blancas',
    ' tofu',
    ' seitan',
    ' salmon',
    ' merluza',
    ' huevo',
    ' hamburguesa',
  ];

  /// Adivina el tipo por el nombre; null si no lo parece. El orden importa:
  /// "cebolla picada" es picado, "pollo marinado" es semi-preparado y
  /// "salsa boloñesa" es proteína (lleva carne).
  static String? guessRole(String name) {
    if (_hasAny(name, _chopped)) return 'chopped';
    if (_hasAny(name, _kit)) return 'kit';
    if (_hasAny(name, _wrapped)) return 'wrapped';
    if (_hasAny(name, _meatSauce)) return 'protein';
    if (_hasAny(name, _sauce)) return 'sauce';
    if (_hasAny(name, _veg)) return 'veg';
    if (_hasAny(name, _base)) return 'base';
    if (_hasAny(name, _protein)) return 'protein';
    return null;
  }

  /// Tipo en Mi congelador de un producto de Mi cocina, o null si no está en
  /// el congelador o es un producto comprado normal. La verdura congelada
  /// comprada (brócoli, guisantes...) cuenta como pieza de verdura.
  static String? roleOf(InventoryItem i) {
    if (i.category != 'Congelador' || i.quantity <= 0) return null;
    final set = i.freezerRole;
    if (set != null && (kFreezerRoles.contains(set) || set == 'dish')) {
      return set;
    }
    if (i.kind == 'dish') return 'dish';
    final guess = guessRole(i.name);
    if (i.kind == 'prep') return guess ?? 'base';
    if (guess == 'veg' || guess == 'chopped' || guess == 'kit') return guess;
    return null;
  }

  /// Grupo visible para un rol interno.
  static FreezerGroup groupForRole(String role) => switch (role) {
    'dish' || 'wrapped' => FreezerGroup.ready,
    'kit' => FreezerGroup.semi,
    _ => FreezerGroup.ingredients,
  };

  /// Grupo visible de [i], o `null` si es un comprado sin clasificar.
  static FreezerGroup? groupOf(InventoryItem i) {
    final r = roleOf(i);
    return r == null ? null : groupForRole(r);
  }

  /// Rol interno al guardar o mover un producto a [group].
  static String defaultRoleForGroup(FreezerGroup group, {String name = ''}) =>
      switch (group) {
        FreezerGroup.ready => guessRole(name) == 'wrapped' ? 'wrapped' : 'dish',
        FreezerGroup.semi => 'kit',
        FreezerGroup.ingredients => switch (guessRole(name)) {
          final g?
              when g == 'chopped' ||
                  g == 'base' ||
                  g == 'protein' ||
                  g == 'sauce' ||
                  g == 'veg' =>
            g,
          _ => 'chopped',
        },
      };

  /// Raciones que da un producto del congelador.
  static int portionsOf(InventoryItem i) {
    final s = i.servings;
    if (s != null && s > 0) return s.round();
    if (i.kind == 'ingredient') {
      // Verdura comprada: unas 120 g por ración; una bolsa, unas 4.
      if (i.unit == 'g') return math.max(1, (i.quantity / 120).floor());
      if (i.unit == 'kg') return math.max(1, (i.quantity * 1000 / 120).floor());
      return math.max(1, (i.quantity * 4).floor());
    }
    return math.max(0, i.quantity.floor());
  }

  /// Días que aguanta bien en el congelador lo hecho en casa, según tipo.
  /// Estimación prudente: arroz cocido 1 mes, carne cocinada 2, crudo
  /// aliñado y salsas 3, verdura picada en crudo 6, escaldada 8.
  static int defaultDays(String role) => switch (role) {
    'kit' => 90,
    'wrapped' => 60,
    'base' => 30,
    'protein' => 60,
    'sauce' => 90,
    'veg' => 240,
    'chopped' => 180,
    _ => InventoryItem.defaultFreezerDays,
  };

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Lo que conviene gastar ya: lleva 2 meses o le quedan 14 días o menos.
  /// Solo lo hecho en casa (lo comprado tiene su fecha en En casa).
  static List<InventoryItem> useSoon(
    Iterable<InventoryItem> items, {
    DateTime? now,
  }) {
    final today = _day(now ?? DateTime.now());
    bool old(InventoryItem i) {
      final exp = i.effectiveExpiry;
      if (exp != null && calendarDays(today, _day(exp)) <= 14) return true;
      final on = i.frozenOn;
      return on != null && calendarDays(_day(on), today) >= 60;
    }

    final out = [
      for (final i in items)
        if (roleOf(i) != null && i.kind != 'ingredient' && old(i)) i,
    ];
    out.sort(
      (a, b) => (a.effectiveExpiry ?? DateTime(9999)).compareTo(
        b.effectiveExpiry ?? DateTime(9999),
      ),
    );
    return out;
  }

  static Map<String, List<InventoryItem>> pieces(
    Iterable<InventoryItem> items,
  ) {
    final by = <String, List<InventoryItem>>{};
    for (final i in items) {
      final r = roleOf(i);
      if (r != null && kFreezerPieceRoles.contains(r)) {
        by.putIfAbsent(r, () => []).add(i);
      }
    }
    return by;
  }

  /// Combinaciones de táper con las piezas: cada base con cada proteína, con
  /// la salsa y la verdura de las que más hay. Primero las que más tápers
  /// dan y, a igualdad, las que caducan antes.
  static List<FreezerCombo> combos(
    Iterable<InventoryItem> items, {
    int max = 3,
  }) {
    final by = pieces(items);
    InventoryItem? most(String role) {
      final l = by[role];
      if (l == null || l.isEmpty) return null;
      return l.reduce((a, b) => portionsOf(b) > portionsOf(a) ? b : a);
    }

    final sauce = most('sauce');
    final veg = most('veg');
    final out = <FreezerCombo>[];
    for (final b in by['base'] ?? const <InventoryItem>[]) {
      for (final p in by['protein'] ?? const <InventoryItem>[]) {
        final n = math.min(portionsOf(b), portionsOf(p));
        if (n <= 0) continue;
        out.add(
          FreezerCombo(
            base: b,
            protein: p,
            sauce: sauce,
            veg: veg,
            portions: n,
          ),
        );
      }
    }
    DateTime exp(FreezerCombo c) {
      final a = c.base.effectiveExpiry ?? DateTime(9999);
      final b = c.protein.effectiveExpiry ?? DateTime(9999);
      return a.isBefore(b) ? a : b;
    }

    out.sort((a, b) {
      final byN = b.portions.compareTo(a.portions);
      return byN != 0 ? byN : exp(a).compareTo(exp(b));
    });
    return out.take(max).toList();
  }

  /// Tápers que se pueden montar en total: una ración de base con una de
  /// proteína.
  static int comboPortions(Iterable<InventoryItem> items) {
    var base = 0;
    var protein = 0;
    for (final i in items) {
      final r = roleOf(i);
      if (r == 'base') base += portionsOf(i);
      if (r == 'protein') protein += portionsOf(i);
    }
    return math.min(base, protein);
  }

  static FreezerSummary summarize(Iterable<InventoryItem> items) {
    var dish = 0;
    var kit = 0;
    var others = 0;
    for (final i in items) {
      if (i.category != 'Congelador' || i.quantity <= 0) continue;
      final r = roleOf(i);
      // Los bocadillos del cole son almuerzos, no comidas resueltas.
      if ((r == 'dish' || r == 'wrapped') && !isSandwichName(i.name)) {
        dish += portionsOf(i);
      }
      if (r == 'kit') kit += portionsOf(i);
      if (r == null) others++;
    }
    return FreezerSummary(
      dishPortions: dish,
      kitPortions: kit,
      comboPortions: comboPortions(items),
      others: others,
    );
  }

  /// Raciones por tipo, para saber de qué falta más en la sesión.
  static Map<String, int> stockByRole(Iterable<InventoryItem> items) {
    final out = <String, int>{};
    for (final i in items) {
      final r = roleOf(i);
      if (r == null || r == 'dish') continue;
      out[r] = (out[r] ?? 0) + portionsOf(i);
    }
    return out;
  }

  /// Cómo queda un producto del congelador tras comer [mealServings]
  /// raciones de él; null = se acaba. Las bolsas se cuentan por bolsa; lo
  /// demás, por raciones.
  static ({double quantity, double? servings})? afterMeal(
    InventoryItem i, {
    int? mealServings,
  }) {
    if (i.unit == 'unidades' && i.kind != 'ingredient') {
      // Envueltos: uno por persona.
      final left = i.quantity - (mealServings ?? 1);
      if (left <= 0) return null;
      return (quantity: left, servings: left);
    }
    if (i.unit == 'bolsas') {
      final bags = i.quantity - 1;
      if (bags <= 0) return null;
      final s = i.servings;
      return (
        quantity: bags,
        servings: s == null ? null : (s * bags / i.quantity).roundToDouble(),
      );
    }
    final s = i.servings;
    if (s != null && s > 0) {
      final left = s - (mealServings ?? s);
      if (left <= 0) return null;
      return (
        quantity: i.unit == 'comidas' ? i.quantity : left,
        servings: left,
      );
    }
    final left = i.quantity - 1;
    return left <= 0 ? null : (quantity: left, servings: null);
  }

  /// Lo que queda de una pieza tras sacar [take] raciones; null = se acaba.
  static ({double quantity, double? servings})? afterTaking(
    InventoryItem i,
    int take,
  ) {
    final have = portionsOf(i);
    final left = have - take;
    if (left <= 0) return null;
    if (i.servings != null && i.servings! > 0) {
      final ratio = left / have;
      return (
        quantity: i.unit == 'raciones'
            ? left.toDouble()
            : math.max(0.1, (i.quantity * ratio * 10).round() / 10),
        servings: left.toDouble(),
      );
    }
    final ratio = left / have;
    return (
      quantity: math.max(0.1, (i.quantity * ratio * 10).round() / 10),
      servings: null,
    );
  }

  // ---------------------------------------------------------------------
  // Sesión de preparar
  // ---------------------------------------------------------------------

  static const _chopWords = [
    'cebolla',
    'cebolleta',
    'puerro',
    'ajo',
    'pimiento',
    'zanahoria',
    'calabacin',
    'apio',
    'tomate',
    'berenjena',
    'champinon',
    'brocoli',
    'jengibre',
  ];

  /// Verduras de [ingredients] que hay que picar (nombre corto, sin repetir).
  static List<String> choppable(Iterable<String> ingredients) {
    final out = <String>[];
    for (final name in ingredients) {
      final n = normalizeCategoryText(name);
      if (n.contains('triturado') ||
          n.contains('frito') ||
          n.contains('concentrado') ||
          n.contains('polvo') ||
          n.contains('molido') ||
          n.contains('pimenton')) {
        continue;
      }
      for (final w in _chopWords) {
        if (RegExp('\\b$w').hasMatch(n) && !out.contains(w)) out.add(w);
      }
    }
    return out;
  }

  /// Minutos con las manos de [c]. Con procesadora, picar va más rápido.
  static int handsOn(PrepCandidate c, {required bool processor}) {
    final chops = choppable(c.ingredients).isNotEmpty;
    final m = processor && chops
        ? (c.prepMinutes * 0.6).round()
        : c.prepMinutes;
    return math.max(3, m);
  }

  /// Minutos de una sesión con [picks]: lo de las manos va seguido y el
  /// fuego de lo que se cocina se solapa con ello; más 10 minutos para
  /// enfriar, repartir y etiquetar.
  static int sessionMinutes(
    List<PrepCandidate> picks, {
    required bool processor,
  }) {
    if (picks.isEmpty) return 0;
    final hands = picks.fold<int>(
      0,
      (s, c) => s + handsOn(c, processor: processor),
    );
    final fire = picks
        .where((c) => !c.isKit)
        .fold<int>(0, (m, c) => math.max(m, c.cookMinutes));
    return math.max(hands, fire + 5) + 10;
  }

  /// Elige qué preparar en [minutes]: primero el tipo del que menos hay,
  /// sin repetir tipo hasta haberlos probado todos; dentro de cada tipo,
  /// las favoritas y las del hogar antes que las nuevas.
  static PrepSession planSession({
    required List<PrepCandidate> candidates,
    required int minutes,
    required bool processor,
    Map<String, int> stock = const {},
    int maxPicks = 5,
  }) {
    // Las bolsas son comidas enteras; para un táper hacen falta proteína y
    // base. Lo troceado y la verdura, si sobra tiempo.
    const priority = [
      'kit',
      'wrapped',
      'protein',
      'base',
      'sauce',
      'chopped',
      'veg',
    ];
    int need(String role) =>
        (role == 'kit' || role == 'wrapped' ? 6 : 4) - (stock[role] ?? 0);

    final roles = [
      for (final r in priority)
        if (candidates.any((c) => c.role == r)) r,
    ];
    roles.sort((a, b) {
      final na = need(a) > 0;
      final nb = need(b) > 0;
      if (na != nb) return na ? -1 : 1;
      return priority.indexOf(a).compareTo(priority.indexOf(b));
    });

    int rank(PrepCandidate c) =>
        (c.favorite ? 0 : 2) + (c.recipeId != null ? 0 : 1);
    final byRole = {
      for (final r in roles)
        r: [
          for (final c in candidates)
            if (c.role == r) c,
        ]..sort((a, b) => rank(a).compareTo(rank(b))),
    };

    final picks = <PrepCandidate>[];
    for (var round = 1; round <= maxPicks; round++) {
      var added = false;
      for (final r in roles) {
        if (picks.length >= maxPicks) break;
        if (picks.where((p) => p.role == r).length >= round) continue;
        for (final c in byRole[r]!) {
          if (picks.contains(c)) continue;
          if (sessionMinutes([...picks, c], processor: processor) <= minutes) {
            picks.add(c);
            added = true;
            break;
          }
        }
      }
      if (!added) break;
    }
    return PrepSession(
      picks: picks,
      minutes: sessionMinutes(picks, processor: processor),
      steps: steps(picks),
    );
  }

  /// Orden de la sesión: el fuego primero (lo más largo antes), picar todo
  /// junto, llenar las bolsas, enfriar y repartir, etiquetar.
  static List<PrepStep> steps(List<PrepCandidate> picks) {
    if (picks.isEmpty) return const [];
    final fire = [
      for (final c in picks)
        if (!c.isKit && c.cookMinutes > 0) c,
    ]..sort((a, b) => b.cookMinutes.compareTo(a.cookMinutes));
    final chops = choppable(picks.expand((c) => c.ingredients));
    return [
      for (final c in fire)
        PrepStep(PrepStepKind.cookFirst, c.title, c.cookMinutes),
      if (chops.isNotEmpty)
        PrepStep(PrepStepKind.chopAll, '', chops.length, chops.join(', ')),
      for (final c in picks)
        if (c.isKit) PrepStep(PrepStepKind.fillBags, c.title, c.bags),
      if (fire.isNotEmpty) const PrepStep(PrepStepKind.coolAndPortion),
      for (final c in picks)
        if (c.isWrapped) PrepStep(PrepStepKind.wrapEach, c.title, c.portions),
      const PrepStep(PrepStepKind.label),
    ];
  }
}
