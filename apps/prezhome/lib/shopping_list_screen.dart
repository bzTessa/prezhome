import 'widgets/animations/staggered_entrance.dart';
import 'utils/sentence_case.dart';
import 'widgets/error_view.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/home_extras.dart';
import 'models/medicine.dart';
import 'models/shopping_list_item.dart';
import 'services/home_extras.dart';
import 'services/medicines.dart';
import 'services/food_photo_service.dart';
import 'services/offline_provider.dart';
import 'services/offline_repository.dart';
import 'services/price_memory.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'widgets/skeleton.dart';
import 'models/shopping_category.dart';
import 'models/shopping_list.dart';
import 'models/supermarket.dart';
import 'services/home_country.dart';
import 'services/home_supermarkets.dart';
import 'services/nearby_stores_service.dart';
import 'services/plan_shopping.dart';
import 'services/product_photo_resolver.dart';
import 'services/shopping_checkout.dart';
import 'shopping_lists_overview_screen.dart';
import 'services/count_prefs.dart';
import 'services/daily_items.dart';
import 'services/product_search_service.dart';
import 'services/store_comparison.dart';
import 'utils/offline_actions.dart';
import 'utils/realtime_sync.dart';
import 'utils/shopping_categories.dart';
import 'utils/shopping_celebration.dart';
import 'utils/practical_quantity.dart';
import 'utils/shopping_display.dart';
import 'utils/shopping_quick_add.dart';
import 'utils/shopping_share.dart';
import 'scan_ticket_screen.dart';
import 'widgets/animations/celebrate.dart';
import 'widgets/animations/confetti.dart';
import 'widgets/animations/swipe_action.dart';
import 'widgets/food_category_icon.dart';
import 'widgets/empty_state.dart';
import 'widgets/food_image.dart';
import 'widgets/supermarket_badge.dart';
import 'widgets/pending_sync_indicator.dart';
import 'widgets/product_photo_menu.dart';
import 'widgets/product_search_sheet.dart';
import 'widgets/segmented_pill.dart';
import 'widgets/shopping/pack_size_dialog.dart';
import 'widgets/shopping/plan_range_sheet.dart';
import 'widgets/shopping/shopping_parts.dart';
import 'widgets/shopping/store_comparison_sheet.dart';
import 'widgets/animations/app_transitions.dart';
import 'utils/debouncer.dart';
import 'utils/friendly_error.dart';
import 'theme/app_section.dart';
import 'utils/money.dart';
import 'l10n/l10n.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Lista de la compra del hogar (compartida por RLS).
///
/// Muestra los items pendientes y, debajo, los ya comprados (atenuados).
/// Permite anadir cosas a mano, marcarlas como compradas, borrarlas y
/// generar la lista automaticamente a partir del plan semanal de comidas:
/// junta los ingredientes de las recetas planificadas de la semana y descuenta
/// lo que ya hay en el inventario cuando el match es fiable.
class ShoppingListScreen extends StatefulWidget {
  final bool embedded;
  const ShoppingListScreen({super.key, this.embedded = false});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  /// Modo tienda (ver [ShoppingSummaryHeader.inStore]).
  bool _inStore = false;

  static const _inStoreKey = 'shop_in_store';

  void _toggleStore() {
    HapticFeedback.selectionClick();
    _setInStore(!_inStore);
  }

  /// Entra o sale del modo tienda y lo recuerda: si el sistema cierra la app
  /// en mitad de la compra, al volver sigue en la tienda.
  void _setInStore(bool value) {
    setState(() => _inStore = value);
    (value ? WakelockPlus.enable() : WakelockPlus.disable()).catchError((_) {});
    OfflineProvider.instance.store
        .write(_inStoreKey, value ? '1' : '')
        .catchError((_) {});
  }

  Future<void> _loadInStore() async {
    try {
      final raw = await OfflineProvider.instance.store.read(_inStoreKey);
      if (mounted && raw == '1' && !_inStore) _setInStore(true);
    } catch (_) {}
  }

  final SupabaseClient _client = Supabase.instance.client;

  // Repositorios offline-first COMPARTIDOS (singletons): esta pantalla y su
  // gemela embebida/ruta comparten la misma caché y la misma cola en memoria.
  // La compra escribe en el repo de shopping_list_items; _addToPantry al marcar
  // comprado encola una op en el repo de inventory_items.
  final OfflineRepository _repo = OfflineProvider.instance.shopping;
  final OfflineRepository _inventoryRepo = OfflineProvider.instance.inventory;

  late Future<List<ShoppingListItem>> _itemsFuture;

  // Última lista pintada: los cambios locales (marcar, quitar) se aplican
  // sobre ella AL INSTANTE, sin esperar a la red.
  List<ShoppingListItem>? _shown;

  /// Lo que "Te toca" comprar, guardado mientras no cambien los nombres.
  int? _dueKey;
  List<({String name, int everyDays})> _due = const [];

  /// Lo que se acaba pronto por "Lo de cada día" (la leche del kéfir).
  List<({String name, String forItem})> _dailyLow = const [];

  Future<void> _loadDailyLow() async {
    final low = await DailyItems(Supabase.instance.client).runningLow();
    if (mounted) setState(() => _dailyLow = low);
  }

  // Los avisos en vivo llegan a ráfagas (p. ej. al poner fotos): se agrupan
  // en un solo refresco, y nunca se solapan dos refrescos.
  Timer? _realtimeDebounce;
  Timer? _realtimeDownTimer;
  DateTime? _pricesLoadedAt;
  DateTime? _suggestionsLoadedAt;

  // Convergencia tras ráfagas de +/- (o toggles): el cambio se ve y se
  // persiste al instante; el reload/refresco de fondo se agrupa en una sola
  // pasada cuando la persona deja de tocar (anti-tirones del stepper).
  final Debouncer _converge = Debouncer();
  bool _refreshing = false;

  // Hasta el primer refresco remoto, una caché vacía no significa "lista
  // vacía": se sigue viendo el esqueleto en vez del estado vacío.
  bool _remoteTried = false;
  bool _refreshAgain = false;
  bool _generating = false;
  bool _finishing = false;

  // Nº de cambios pendientes de sincronizar (cola no vacía) para el indicador
  // discreto. Se recalcula tras cada carga/escritura.
  int _pendingCount = 0;

  // Contador monótono para desempatar de forma estable el orden de las ops
  // encoladas (y para generar ids temporales de inserts offline).
  int _opSeq = 0;

  // Fila cuya píldora de cantidad está expandida en − / +.
  String? _editingQtyId;

  // "Lo habitual" recién añadido: el chip sigue a la vista con su check un
  // momento para poder añadir varios seguidos.
  final Set<String> _justAdded = {};

  // Confeti al terminar la compra.
  bool _finishConfetti = false;

  // Preferencias de vista de ESTE dispositivo (fotos, agrupar por pasillo).
  ShoppingViewPrefs _view = const ShoppingViewPrefs();

  // Súper del hogar (el primero es el principal) y el hogar al que pertenecen.
  List<String> _superKeys = [];

  /// Súper de la lista [listId]: el que nombra la lista ("Lidl", "Frutería
  /// Mari") o, si no nombra ninguno, el principal del hogar. Sus fotos y
  /// precios van primero en esa lista.
  String? _storeForList(String? listId) {
    if (listId != null) {
      for (final l in _lists) {
        if (l.id != listId) continue;
        final k = Supermarket.keyForListName(l.name, _superKeys);
        if (k != null) return k;
      }
    }
    return _superKeys.isEmpty ? null : _superKeys.first;
  }

  String? get _listStoreKey => _storeForList(_activeListId);
  String? _superHomeId;

  // ---- Multi-lista (migración 0045) --------------------------------------
  // Listas de la compra del hogar y lista ACTIVA. Las operaciones de la
  // pantalla (generar del plan, añadir, filtrar la vista) se refieren a la
  // lista activa. listId null = "Lista principal" (filas antiguas o sin lista).
  List<ShoppingList> _lists = [];
  String? _activeListId; // null => "Lista principal"

  // Categorías personalizadas del hogar (secciones). Se usan para la vista
  // agrupada y el CRUD. Pueden estar vacías si el hogar aún no las ha sembrado.
  List<ShoppingCategory> _categories = [];

  // Overrides manuales de expandido/colapsado por categoría de la compra
  // (clave = FoodCategory.name). Las categorías de pendientes arrancan TODAS
  // expandidas (lo que falta por comprar sí apremia); lo que la usuaria plega a
  // mano se recuerda aquí mientras la pantalla viva.
  final Map<String, bool> _catCollapsed = {};

  // Precios conocidos del hogar (para estimar el coste de la compra).
  Map<String, ProductPrice> _prices = {};

  /// Compras de los tickets (nombre y día) para saber qué "te toca".
  List<({String name, DateTime date})> _purchases = const [];

  /// Lo que en la despensa está a 0.
  List<String> _outAtHome = const [];

  /// Fotos guardadas del hogar por nombre normalizado (para las sugerencias).
  Map<String, String> _photoByName = const {};

  /// Pestaña de sugerencias elegida: 0 = te toca, 1 = te falta en casa.
  int _sugTab = 0;
  bool _sugAll = false;
  bool _sugExpanded = false;

  // Guarda para disparar la celebración (Miau + confeti) SOLO en la transición
  // a 0 pendientes (de >0 a 0), no en cada rebuild ni al cambiar de tab en el
  // IndexedStack. La detección de la transición es lógica PURA
  // (ShoppingCelebrationGate) y ocurre al COMPLETAR el fetch, NO dentro de
  // build(): así un rebuild que no cambia el conteo (p. ej. borrar un comprado
  // estando ya en 0 pendientes) no reproduce el confeti. El flag se CONSUME al
  // construir el sliver para no repetir el rebote.
  final ShoppingCelebrationGate _celebrationGate = ShoppingCelebrationGate();

  // Canal Realtime de la lista de la compra del hogar. Se abre UNA sola vez en
  // initState (filtrado por home_id) y se cierra en dispose. Si el otro miembro
  // del hogar tacha o cambia un producto, recargamos la lista al instante. La
  // pantalla va embebida en DespensaTab dentro de un IndexedStack siempre vivo,
  // así que basta con abrirlo una vez y cerrarlo al destruir el estado.
  RealtimeChannel? _channel;

  // Guarda PURA que decide mostrar el aviso de "sin conexión en vivo" una sola
  // vez (sin spamear) y lo rearma al reconectar. La red vive aquí; la decisión,
  // en lib/utils/realtime_sync.dart (testeable).
  final RealtimeNoticeGate _noticeGate = RealtimeNoticeGate();

  @override
  void initState() {
    super.initState();
    // OFFLINE-FIRST: pintamos AL INSTANTE desde la caché local (sin esperar a
    // la red, aunque no haya cobertura) y, en paralelo, lanzamos el refresco
    // remoto que, al llegar, reemplaza la lista por la ya sincronizada.
    _itemsFuture = _loadFromCache();
    _refreshFromRemote();
    _subscribeRealtime();
    _loadListsAndCategories();
    _loadViewPrefs();
    _loadSupermarkets();
    _loadInStore();
    _loadDailyLow();
  }

  /// Siguiente número de secuencia para encolar/identificar ops de forma
  /// estable (monótono mientras viva la pantalla).
  int _nextSeq() => _opSeq++;

  /// Convierte las filas crudas (de la caché o del remoto) en modelos,
  /// aplicando el MISMO orden que usaba la consulta a Supabase: primero los
  /// pendientes y, dentro de cada grupo, por fecha de creación ascendente.
  List<ShoppingListItem> _rowsToItems(List<Map<String, dynamic>> rows) {
    final items = rows.map(ShoppingListItem.fromMap).toList();
    items.sort(compareShoppingItems);
    // Orden congelado: lo que ya se ve no cambia de sitio al marcarlo ni al
    // llegar un refresco; lo nuevo va detrás. Así ninguna fila salta.
    for (final i in items) {
      _order.putIfAbsent(_orderKey(i), () => _orderNext++);
    }
    items.sort(
      (a, b) => _order[_orderKey(a)]!.compareTo(_order[_orderKey(b)]!),
    );
    return items;
  }

  /// Posición de cada producto en pantalla mientras esté abierta.
  final Map<String, int> _order = {};
  int _orderNext = 0;
  static String _orderKey(ShoppingListItem i) => i.id ?? 'n:${i.name}';

  /// Carga INSTANTÁNEA desde la caché local (último estado conocido + ops
  /// pendientes aplicadas de forma optimista). No toca la red.
  Future<List<ShoppingListItem>> _loadFromCache() async {
    final rows = await _repo.readCached();
    _pendingCount = _repo.pendingCount + _inventoryRepo.pendingCount;
    final items = _rowsToItems(rows);
    _shown = items;
    _registerCelebration(items);
    // Los precios conocidos del hogar son best-effort y no bloquean la carga
    // instantánea: se intentan al refrescar desde el remoto.
    return items;
  }

  /// Registra en el gate puro la transición a 0 pendientes (celebración) FUERA
  /// de build(), igual que hacía el fetch original.
  void _registerCelebration(List<ShoppingListItem> items) {
    final nPend = items.where((i) => !i.checked).length;
    final hayComprados = items.any((i) => i.checked);
    _celebrationGate.registerFetch(
      currentPending: nPend,
      hasPurchased: hayComprados,
    );
  }

  /// Refresca desde Supabase (fetch + merge con pendientes + guardar caché) y,
  /// de paso, drena la cola si hay red. Si falla (sin cobertura) cae de vuelta
  /// a la caché sin romper la UI. Nunca usamos arrow con Future en setState:
  /// calculamos los datos antes y luego setState con cuerpo de bloque.
  Future<void> _refreshFromRemote() async {
    if (_refreshing) {
      _refreshAgain = true;
      return;
    }
    _refreshing = true;
    try {
      final rows = await _repo.refreshFromRemote();
      // Aprovechamos que hay red para intentar drenar también el inventario
      // (p. ej. los artículos que pasaron de la compra a la despensa offline).
      await _inventoryRepo.tryDrain();
      final items = _rowsToItems(rows);
      final pricesBefore = _pricesKey();
      await _loadPrices();
      if (!mounted) return;
      _registerCelebration(items);
      final pending = _repo.pendingCount + _inventoryRepo.pendingCount;
      if (!_sameItems(_shown, items) ||
          pending != _pendingCount ||
          _pricesKey() != pricesBefore) {
        setState(() {
          _shown = items;
          _pendingCount = pending;
        });
      }
      _upgradePhotosOnce(items);
      _fillPacks();
      unawaited(_refreshStoreCosts(items));
    } catch (_) {
      // Sin conexión: nos quedamos con lo que ya pintamos desde la caché.
    } finally {
      _refreshing = false;
      if (!_remoteTried && mounted) setState(() => _remoteTried = true);
      if (_refreshAgain && mounted) {
        _refreshAgain = false;
        _refreshFromRemote();
      }
    }
  }

  /// Una vez por pantalla, en segundo plano: a lo pendiente sin foto (o con
  /// foto de banco de imágenes, de OFF o hecha por alguien) se le pone la del
  /// súper; y a lo que tiene foto de otro súper, la del súper de SU lista
  /// ("Lidl" lleva fotos de Lidl) si ese súper lo tiene.
  bool _photosUpgraded = false;
  void _upgradePhotosOnce(List<ShoppingListItem> items) {
    if (_photosUpgraded) return;
    final todo = [
      for (final i in items)
        if (!i.checked && i.id != null && !isLocalId(i.id!)) i,
    ].take(80).toList();
    if (todo.isEmpty) return;
    _photosUpgraded = true;
    () async {
      Timer? photoRefresh;
      try {
        final homeId = await _homeId();
        // Las listas hacen falta para saber de qué súper es cada una.
        if (todo.any(
          (i) => i.listId != null && !_lists.any((l) => l.id == i.listId),
        )) {
          await _loadListsAndCategories();
        }
        final byStore = <String?, List<ShoppingListItem>>{};
        for (final i in todo) {
          (byStore[_storeForList(i.listId)] ??= []).add(i);
        }
        var n = 0;
        for (final e in byStore.entries) {
          n += await PlanShoppingService(_client).fillMissingPhotos(
            homeId,
            e.value,
            supermarketKey: e.key,
            preferStore: true,
            onFound: () {
              photoRefresh?.cancel();
              photoRefresh = Timer(const Duration(milliseconds: 1500), () {
                if (mounted) _refreshFromRemote();
              });
            },
          );
        }
        // Los precios del catálogo recordados al buscar las fotos.
        if (mounted && n > 0) {
          await _loadPrices(force: true);
          if (mounted) _reload();
        }
      } finally {
        photoRefresh?.cancel();
      }
    }().catchError((_) {});
  }

  /// Coste en caja de cada línea pendiente en el súper de su lista, calculado
  /// igual que "Comparar súpers" (mismo producto, envases enteros según el
  /// formato: €/kg, €/L o €/ud). Clave: [storeCostKey].
  Map<String, double> _storeCosts = {};

  /// Foto del producto en el súper de la lista (misma clave): al cambiar de
  /// súper cambian las fotos, salvo las que hizo la persona.
  Map<String, String> _storePhotos = {};

  /// Líneas ya preguntadas al catálogo (con o sin precio): marcar o desmarcar
  /// no vuelve a pedir nada; solo lo nuevo o lo que cambia de cantidad.
  final Set<String> _storeCostsAsked = {};

  Future<void> _refreshStoreCosts(List<ShoppingListItem> items) async {
    final byStore = <String, List<BasketItem>>{};
    // También lo que ya está en el carro: si no, al volver a abrir la lista
    // lo marcado salía con el precio aproximado y no cuadraba con la fila.
    for (final i in items) {
      final store = _storeForList(i.listId);
      if (store == null || catalogKeyFor(store) == null) continue;
      final item = (name: i.name, quantity: i.quantity, unit: i.unit);
      if (!_storeCostsAsked.add(storeCostKey(store, item))) continue;
      (byStore[store] ??= []).add(item);
    }
    if (byStore.isEmpty) return;
    final out = <String, double>{};
    final photos = <String, String>{};
    final service = StoreComparisonService(_client);
    for (final e in byStore.entries) {
      final list = e.value.take(StoreComparisonService.maxItems).toList();
      try {
        final res = await service.compare(
          list,
          [catalogKeyFor(e.key)!],
          allowedHomeStores: {e.key},
        );
        out.addAll(storeLineCosts(e.key, list, res));
        photos.addAll(storeLinePhotos(e.key, list, res));
      } catch (_) {
        // Sin red: se puede volver a intentar en la próxima carga.
        for (final b in list) {
          _storeCostsAsked.remove(storeCostKey(e.key, b));
        }
      }
    }
    if (!mounted || (out.isEmpty && photos.isEmpty)) return;
    setState(() {
      _storeCosts = {..._storeCosts, ...out};
      _storePhotos = {..._storePhotos, ...photos};
    });
  }

  /// Carga best-effort de los precios conocidos del hogar para estimar coste.
  Future<void> _loadPrices({bool force = false}) async {
    final now = DateTime.now();
    final stale =
        force ||
        _pricesLoadedAt == null ||
        now.difference(_pricesLoadedAt!) > const Duration(minutes: 2);
    if (stale) {
      try {
        final homeId = await _homeId();
        _prices = await PriceMemory(_client).loadAll(homeId);
        _countModes = await CountPrefs(_client).load(homeId);
        _pricesLoadedAt = now;
      } catch (_) {
        if (_pricesLoadedAt == null) _prices = {};
      }
    }
    await _loadSuggestions(force: force);
  }

  /// Datos de las sugerencias: fechas de compra de los tickets (6 meses),
  /// lo agotado en la despensa y las fotos guardadas. Best-effort.
  Future<void> _loadSuggestions({bool force = false}) async {
    final now = DateTime.now();
    final stale =
        force ||
        _suggestionsLoadedAt == null ||
        now.difference(_suggestionsLoadedAt!) > const Duration(minutes: 5);
    if (!stale) return;
    try {
      final homeId = await _homeId();
      final since = DateTime.now().subtract(const Duration(days: 180));
      final results = await Future.wait([
        _client
            .from('ticket_items')
            .select('name, created_at, tickets(purchased_at)')
            .eq('home_id', homeId)
            .gte('created_at', since.toUtc().toIso8601String())
            .limit(3000),
        _client
            .from('inventory_items')
            .select('name')
            .eq('home_id', homeId)
            .lte('quantity', 0),
        _client
            .from('food_photo_cache')
            .select('name_normalized, url')
            .eq('home_id', homeId)
            .not('url', 'is', null),
      ]);
      _purchases = [
        for (final r in results[0])
          if (DateTime.tryParse(
                (r['tickets'] as Map?)?['purchased_at']?.toString() ??
                    r['created_at']?.toString() ??
                    '',
              )
              case final date?)
            (name: r['name'].toString(), date: date),
      ];
      _outAtHome = [for (final r in results[1]) r['name'].toString()];
      _photoByName = {
        for (final r in results[2])
          if (!isStockPhoto(r['url']?.toString()))
            r['name_normalized'].toString(): r['url'].toString(),
      };
      _suggestionsLoadedAt = now;
    } catch (_) {
      // Sin red o sin permisos: se queda lo que hubiera.
    }
  }

  /// Carga best-effort las listas y categorías del hogar (migración 0045) y, si
  /// hace falta, SIEMBRA las categorías por defecto en español (idempotente: no
  /// duplica si ya existen). No bloquea la pantalla: si falla (sin red o sin la
  /// migración aplicada todavía) la lista sigue funcionando con list_id null
  /// (Lista principal) y categoría de texto libre. Nunca lanza hacia la UI.
  Future<void> _loadListsAndCategories() async {
    try {
      final homeId = await _homeId();

      final listRows = await _client
          .from('shopping_lists')
          .select()
          .eq('home_id', homeId)
          .order('created_at', ascending: true);
      final lists = (listRows as List)
          .map((m) => ShoppingList.fromMap(Map<String, dynamic>.from(m as Map)))
          .toList();

      var catRows = await _client
          .from('shopping_categories')
          .select()
          .eq('home_id', homeId)
          .order('position', ascending: true);
      // Seed idempotente de categorías por defecto si el hogar no tiene ninguna.
      if ((catRows as List).isEmpty) {
        await _seedDefaultCategories(homeId);
        catRows = await _client
            .from('shopping_categories')
            .select()
            .eq('home_id', homeId)
            .order('position', ascending: true);
      }
      // Pasillos nuevos para los hogares que ya tenían categorías (una vez:
      // si la persona borra alguno, no vuelve mientras quede otro).
      final have = {
        for (final m in catRows) normalizeCategoryText('${m['name']}'),
      };
      if (!kNewShoppingCategories.any(
        (n) => have.contains(normalizeCategoryText(n)),
      )) {
        await _addNewCategories(homeId, catRows.length);
        catRows = await _client
            .from('shopping_categories')
            .select()
            .eq('home_id', homeId)
            .order('position', ascending: true);
      }
      // Con el botiquín encendido, la compra tiene pasillo Farmacia.
      try {
        final extras = await HomeExtras(_client).load(homeId);
        final hasPharmacy = (catRows as List).any(
          (m) =>
              normalizeCategoryText('${m['name']}') ==
              normalizeCategoryText(kPharmacyAisle),
        );
        if (extras.contains(HomeExtra.meds) && !hasPharmacy) {
          await Medicines(_client).ensurePharmacyAisle(homeId);
          catRows = await _client
              .from('shopping_categories')
              .select()
              .eq('home_id', homeId)
              .order('position', ascending: true);
        }
      } catch (_) {}
      final categories = (catRows as List)
          .map(
            (m) =>
                ShoppingCategory.fromMap(Map<String, dynamic>.from(m as Map)),
          )
          .toList();

      if (!mounted) return;
      setState(() {
        _lists = lists;
        _categories = categories;
        // Si la lista activa ya no existe, volvemos a la principal.
        if (_activeListId != null && !lists.any((l) => l.id == _activeListId)) {
          _activeListId = null;
        }
      });
    } catch (_) {
      // Sin migración aplicada / sin red: seguimos con Lista principal.
    }
  }

  /// Siembra las categorías por defecto (en español) para el hogar. Best-effort
  /// e idempotente a nivel de pantalla: solo se llama cuando no hay ninguna.
  Future<void> _seedDefaultCategories(String homeId) async {
    try {
      final names = defaultCategoryNames();
      final rows = <Map<String, dynamic>>[];
      for (var i = 0; i < names.length; i++) {
        rows.add(
          ShoppingCategory(
            homeId: homeId,
            name: names[i],
            position: i,
          ).toInsertMap(),
        );
      }
      await _client.from('shopping_categories').insert(rows);
    } catch (_) {
      // Si falla el seed, no pasa nada: la UI tolera categorías vacías.
    }
  }

  Future<void> _addNewCategories(String homeId, int from) async {
    try {
      await _client.from('shopping_categories').insert([
        for (var i = 0; i < kNewShoppingCategories.length; i++)
          ShoppingCategory(
            homeId: homeId,
            name: kNewShoppingCategories[i],
            position: from + i,
          ).toInsertMap(),
      ]);
    } catch (_) {
      // Best-effort, como el seed.
    }
  }

  /// Abre el canal Realtime filtrado por el hogar del usuario. Resuelve el
  /// home_id sin bloquear la UI (la lista ya se está cargando por su cuenta).
  /// Ante cualquier insert/update/delete recarga la lista de forma idempotente
  /// (reusa _reload, que vuelve a consultar la BD): así la escritura propia y
  /// su "eco" Realtime convergen al MISMO estado, sin duplicados ni parpadeo.
  ///
  /// Esta pantalla se instancia DOS veces: embebida en DespensaTab (IndexedStack
  /// siempre vivo) y como ruta propia empujada desde HomeTab. Para que cada
  /// estado tenga SU canal (y no compartan topic, lo que haría que un
  /// removeChannel tirara el canal del otro), el topic incluye un id único por
  /// instancia (identityHashCode): cada estado abre y cierra el suyo.
  Future<void> _subscribeRealtime() async {
    try {
      // Resolvemos el hogar SIN pasar por el aviso de "sin conexión": que no
      // haya sesión o perfil no es un fallo de conectividad, solo significa que
      // no hay nada que escuchar todavía (igual que en tasks_screen).
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _client
          .from('profiles')
          .select('home_id')
          .eq('id', user.id)
          .maybeSingle();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null || !mounted) return;
      final channel = _client
          .channel(
            'public:shopping_list_items:$homeId:${identityHashCode(this)}',
          )
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'shopping_list_items',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'home_id',
              value: homeId,
            ),
            callback: (_) {
              if (!mounted) return;
              // Un eco remoto refresca vía refreshFromRemote (fetch + merge con
              // pendientes), de modo que NO borre un cambio local todavía sin
              // sincronizar.
              _realtimeDebounce?.cancel();
              _realtimeDebounce = Timer(const Duration(milliseconds: 600), () {
                if (mounted) _refreshFromRemote();
              });
            },
          )
          .subscribe((status, [error]) {
            _onChannelStatus(status);
          });
      _channel = channel;
    } catch (_) {
      // Abrir el canal puede fallar sin red: no pasa nada, la pantalla sigue
      // funcionando vía FutureBuilder/_reload. Avisamos una sola vez con el
      // gate puro. (La ausencia de sesión/hogar ya se trató arriba con un
      // return silencioso: no es un fallo de conectividad.)
      _notifyRealtimeDown();
    }
  }

  /// Traduce el estado real de Supabase a nuestro estado PURO y, si el gate
  /// decide que hay que avisar, muestra el SnackBar discreto una sola vez.
  void _onChannelStatus(RealtimeSubscribeStatus status) {
    final RealtimeChannelState state;
    switch (status) {
      case RealtimeSubscribeStatus.subscribed:
        state = RealtimeChannelState.subscribed;
        _realtimeDownTimer?.cancel();
        _realtimeDownTimer = null;
        // Al (re)conectar el canal, la red responde: intentamos vaciar la cola
        // de cambios pendientes en segundo plano.
        _drainOnReconnect();
        break;
      case RealtimeSubscribeStatus.channelError:
        state = RealtimeChannelState.error;
        break;
      case RealtimeSubscribeStatus.closed:
        state = RealtimeChannelState.closed;
        break;
      case RealtimeSubscribeStatus.timedOut:
        state = RealtimeChannelState.timedOut;
        break;
    }
    if (_noticeGate.registerStatus(state)) {
      _realtimeDownTimer?.cancel();
      // Margen breve: Android cierra sockets inactivos al pasar a segundo
      // plano y el cliente los reabre solo al volver sin perder sincronía.
      _realtimeDownTimer = Timer(const Duration(seconds: 4), () {
        if (mounted) _showRealtimeDownNotice();
      });
    }
  }

  /// Al (re)conectar el canal Realtime, intenta drenar las colas de compra e
  /// inventario (force para saltar la ventana de espera del gate) y refresca el
  /// contador de pendientes del indicador. No usamos arrow con Future en
  /// setState: calculamos antes y aplicamos en bloque.
  Future<void> _drainOnReconnect() async {
    try {
      await _repo.tryDrain(force: true);
      await _inventoryRepo.tryDrain(force: true);
    } catch (_) {
      // Si el drenado falla seguimos offline: la cola se conserva intacta.
    }
    if (!mounted) return;
    final pending = _repo.pendingCount + _inventoryRepo.pendingCount;
    setState(() {
      _pendingCount = pending;
    });
  }

  /// Marca el fallo en el gate y muestra el aviso una sola vez (usado cuando ni
  /// siquiera llegamos a suscribirnos).
  void _notifyRealtimeDown() {
    if (_noticeGate.registerStatus(RealtimeChannelState.error)) {
      _showRealtimeDownNotice();
    }
  }

  /// Aviso DISCRETO con diseño de tarjeta (sin fondo de error, sin tecnicismos)
  /// de que no hay sincronización en vivo. La app sigue funcionando al recargar.
  void _showRealtimeDownNotice() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        content: Text(context.l.shopLiveOffline),
      ),
    );
  }

  @override
  void dispose() {
    if (_inStore) WakelockPlus.disable().catchError((_) {});
    _realtimeDebounce?.cancel();
    _realtimeDownTimer?.cancel();
    _converge.cancel();
    final channel = _channel;
    if (channel != null) {
      _client.removeChannel(channel);
      _channel = null;
    }
    super.dispose();
  }

  /// Recarga tras una escritura optimista: repinta AL INSTANTE desde la caché
  /// (que ya incluye el cambio) y, en segundo plano, refresca desde el remoto
  /// para converger con el servidor y drenar la cola. Nunca usamos arrow con un
  /// Future en setState: calculamos los datos antes y aplicamos en bloque.
  Future<void> _reload() async {
    final rows = await _repo.readCached();
    final items = _rowsToItems(rows);
    final pending = _repo.pendingCount + _inventoryRepo.pendingCount;
    if (!mounted) return;
    _registerCelebration(items);
    // Si nada cambió (lo normal tras un cambio que ya se pintó), no se
    // repinta la lista entera: eso daba tirones al subir y bajar cantidades.
    if (!_sameItems(_shown, items) || pending != _pendingCount) {
      setState(() {
        _shown = items;
        _pendingCount = pending;
      });
    }
    // Convergencia con el servidor y drenado en segundo plano.
    _refreshFromRemote();
  }

  /// Agrupa la convergencia con el servidor tras ráfagas de escrituras rápidas
  /// (p. ej. subir/bajar la cantidad varias veces seguidas). El cambio ya se ha
  /// visto al instante (_showChanged) y persistido en la cola offline; aquí solo
  /// coalescemos el _reload para que NO se re-lea/refresque la lista entera en
  /// cada toque (eso era lo que daba tirones). Varias llamadas seguidas
  /// programan un único _reload, [delay] después del último toque.
  void _scheduleConverge() {
    _converge.run(() {
      if (mounted) _reload();
    });
  }

  /// Obtiene el home_id del usuario autenticado leyendo su perfil.
  Future<String> _homeId() async {
    // El hogar de la sesión ya lo sabe la caché offline: sin red también.
    final local = _repo.homeId;
    if (local != kDefaultLocalHome) return local;
    final cached = _homeIdCache;
    if (cached != null) return cached;
    final user = _client.auth.currentUser;
    if (user == null) throw 'No hay usuario autenticado';
    final profile = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .single();
    final homeId = profile['home_id'] as String?;
    if (homeId == null) throw 'El usuario no esta asignado a ningun hogar.';
    return _homeIdCache = homeId;
  }

  /// Hogar ya leído: añadir no espera a la red para saberlo otra vez.
  String? _homeIdCache;

  /// Huella de los precios recordados, para saber si cambiaron.
  String _pricesKey() => [
    for (final e in _prices.entries)
      '${e.key}:${e.value.lastUnitPrice}:${e.value.avgUnitPrice}',
  ].join('|');

  /// ¿Las dos listas pintan lo mismo? Compara campo a campo sin serializar JSON.
  static bool _sameItems(List<ShoppingListItem>? a, List<ShoppingListItem> b) {
    if (a == null || a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      final x = a[i];
      final y = b[i];
      if (x.id != y.id ||
          x.name != y.name ||
          x.quantity != y.quantity ||
          x.unit != y.unit ||
          x.checked != y.checked ||
          x.imageUrl != y.imageUrl ||
          x.category != y.category ||
          x.categoryId != y.categoryId ||
          x.listId != y.listId ||
          x.packSize != y.packSize ||
          x.source != y.source) {
        return false;
      }
    }
    return true;
  }

  /// Pinta al momento la lista con [changes] aplicados a [item].
  void _showChanged(ShoppingListItem item, Map<String, dynamic> changes) {
    final current = _shown;
    if (current == null) return;
    final updated = [
      for (final i in current)
        if (i.id == item.id)
          ShoppingListItem.fromMap({...i.toCacheMap(), ...changes})
        else
          i,
    ];
    setState(() {
      _shown = updated;
    });
  }

  /// Cambia la cantidad desde la pastilla − / + de la fila.
  Future<void> _setQuantity(ShoppingListItem item, double quantity) async {
    if (item.id == null) return;
    // La pastilla ya enseñó cada toque por su cuenta; aquí llega una sola vez
    // cuando se deja de tocar. El refresco de fondo también se agrupa.
    _showChanged(item, {'quantity': quantity});
    try {
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kShoppingTable,
          id: item.id!,
          changes: {'quantity': quantity},
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      _scheduleConverge();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.couldNotUpdate))),
      );
    }
  }

  /// Termina la compra: pasa lo del carrito a "En casa" una sola vez,
  /// celebra y vacía el carrito de la lista con opción de deshacer todo.
  Future<void> _finishShopping(List<ShoppingListItem> comprados) async {
    final targets = comprados.where((i) => i.id != null).toList();
    if (targets.isEmpty || _finishing) return;
    HapticFeedback.mediumImpact();
    setState(() => _finishing = true);
    try {
      final homeId = await _homeId();
      // Lo del pasillo Farmacia va al botiquín, no a la despensa. Si no se
      // puede guardar (sin red), se queda en el carrito.
      final pharmacy = targets.where(isPharmacyAisleItem).toList();
      var restocked = const <MedicineRestock>[];
      if (pharmacy.isNotEmpty) {
        try {
          restocked = await Medicines(_client).restock(homeId, pharmacy);
        } catch (_) {
          targets.removeWhere(isPharmacyAisleItem);
          pharmacy.clear();
          if (targets.isEmpty) rethrow;
        }
      }
      final receipt = await ShoppingCheckout().checkoutToPantryWithReceipt([
        for (final i in targets)
          if (!isPharmacyAisleItem(i)) i,
      ], homeId: homeId);
      final ids = {for (final i in targets) i.id!};
      // Lista nueva tras guardar: lo que quede se reordena (pendiente arriba).
      _order.clear();
      final current = _shown;
      if (current != null && mounted) {
        setState(() {
          _shown = [
            for (final i in current)
              if (!ids.contains(i.id)) i,
          ];
        });
      }
      final nowMillis = DateTime.now().millisecondsSinceEpoch;
      for (final item in targets) {
        await _repo.applyLocalWrite(
          buildDeleteOp(
            table: kShoppingTable,
            id: item.id!,
            nowMillis: nowMillis,
            seq: _nextSeq(),
          ),
        );
      }
      unawaited(_inventoryRepo.tryDrain(force: true));
      await _reload();
      if (!mounted) return;
      // Con todo guardado ya no se está en la tienda: fuera el modo tienda
      // (si no, se quedaba «Estás en Mercadona» con la lista vacía).
      if (_inStore && (_shown ?? const []).every((i) => i.checked)) {
        _setInStore(false);
      }
      if (!AppMotion.reduceMotionOf(context)) {
        Celebrate.show(
          context,
          size: 200,
          image: 'assets/images/fin_despensa.png',
        );
        setState(() => _finishConfetti = true);
      }
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              pharmacy.isEmpty
                  ? context.l.shopSavedToPantry(targets.length)
                  : targets.length == pharmacy.length
                  ? context.l.medToCabinet(pharmacy.length)
                  : '${context.l.shopSavedToPantry(targets.length - pharmacy.length)}'
                        ' · ${context.l.medToCabinet(pharmacy.length)}',
            ),
            duration: const Duration(seconds: 6),
            persist: false,
            action: SnackBarAction(
              label: context.l.undo,
              onPressed: () => _undoFinishShopping(targets, receipt, restocked),
            ),
          ),
        );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotUpdate)),
          backgroundColor: AppColors.expired,
        ),
      );
    } finally {
      if (mounted) setState(() => _finishing = false);
    }
  }

  Future<void> _undoFinishShopping(
    List<ShoppingListItem> targets,
    PantryCheckoutResult receipt, [
    List<MedicineRestock> restocked = const [],
  ]) async {
    await ShoppingCheckout().undoCheckout(receipt);
    if (restocked.isNotEmpty) {
      try {
        await Medicines(_client).undoRestock(restocked);
      } catch (_) {}
    }
    await _restore(targets);
    unawaited(_inventoryRepo.tryDrain(force: true));
  }

  Future<void> _openScanTicket() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ScanTicketScreen(shoppingListId: _activeListId),
      ),
    );
    if (saved == true && mounted) {
      await _loadPrices(force: true);
      if (!mounted) return;
      await _reload();
      unawaited(_inventoryRepo.refreshFromRemote());
    }
  }

  /// Marca o desmarca en su sitio: la fila se tacha y suma al carro de
  /// abajo, sin moverse ni repintar el resto. Se deshace tocando otra vez.
  Future<void> _toggleChecked(ShoppingListItem item, bool value) async {
    if (item.id == null) return;
    if (_editingQtyId == item.id) _editingQtyId = null;
    HapticFeedback.selectionClick();
    _showChanged(item, {'checked': value});
    try {
      await ShoppingCheckout().setInCart(item, value);
      _scheduleConverge();
    } catch (e) {
      if (!mounted) return;
      _showChanged(item, {'checked': !value});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotUpdate)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Pasa todo lo pendiente de la lista activa al carrito de una vez.
  Future<void> _checkAll() async {
    final current = _shown;
    if (current == null) return;
    final pending = current
        .where((i) => !i.checked && i.listId == _activeListId)
        .length;
    if (pending == 0) return;
    // Sin deshacer: se pregunta antes, que está a un toque de la lista.
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l.shopAllBoughtAsk(pending)),
        content: Text(ctx.l.shopAllBoughtAskHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l.shopAllBought),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _shown = [
        for (final i in current)
          if (!i.checked && i.listId == _activeListId)
            ShoppingListItem.fromMap({...i.toCacheMap(), 'checked': true})
          else
            i,
      ];
    });
    try {
      final homeId = await _homeId();
      await ShoppingCheckout().markAllInCart(
        homeId: homeId,
        listId: _activeListId,
      );
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.shopAllInCart)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.couldNotUpdate))),
      );
    }
  }

  /// Hoja de acciones de un producto (pulsación larga o foto): editar,
  /// cambiar foto (súper/cámara/galería), ajustar cantidad/conteo o quitar.
  Future<void> _openItemActions(ShoppingListItem item) async {
    var sheetQty = item.quantity;
    final cleanName = shoppingCleanName(item.name);
    final aisle = item.category ?? defaultCategoryFor(item.name);
    final countOpts = _countOptionsFor(item);
    final currentCount = _currentCountMode(item);

    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          // El precio sigue a la cantidad que se va eligiendo con +/−.
          final price = _linePrice(
            sheetQty == item.quantity
                ? item
                : ShoppingListItem.fromMap({
                    ...item.toCacheMap(),
                    'quantity': sheetQty,
                  }),
          );
          final sheetQtyLabel = shoppingQtyLabel(
            sheetQty,
            item.unit,
            packSize: item.packSize,
          );
          final canDown =
              shoppingQtyNext(
                sheetQty,
                item.unit,
                up: false,
                packSize: item.packSize,
              ) !=
              null;
          Widget photoCard(
            IconData icon,
            String label,
            String act, {
            bool accent = false,
          }) {
            return Expanded(
              child: Material(
                color: accent
                    ? SectionColors.of(AppSection.compra).tint
                    : AppColors.card,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  side: BorderSide(
                    color: accent
                        ? SectionColors.of(
                            AppSection.compra,
                          ).color.withValues(alpha: 0.35)
                        : AppColors.cardEdge,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.of(ctx).pop(act),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 12,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icon,
                          size: 22,
                          color: accent
                              ? SectionColors.of(AppSection.compra).text
                              : AppColors.inkMuted,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          label,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.label.copyWith(
                            color: accent
                                ? SectionColors.of(AppSection.compra).text
                                : AppColors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.iconTile,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          border: Border.all(color: AppColors.cardEdge),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: FoodImage(
                          name: item.name,
                          itemType: item.itemType,
                          imageUrl: _photoUrlOf(item),
                          photoOnly: true,
                          illustrationFallback: true,
                          fit: BoxFit.contain,
                          size: 56,
                          radius: 14,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Tocar el nombre lo cambia: "Cabeza de ajo"
                            // puede pasar a "Ajos" sin borrar la fila.
                            InkWell(
                              onTap: () => Navigator.of(ctx).pop('rename'),
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              child: Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      cleanName,
                                      style: AppTextStyles.title,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Icon(
                                    Icons.edit_outlined,
                                    size: 18,
                                    color: AppColors.inkMuted,
                                    semanticLabel: ctx.l.rename,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              [aisle, ?price].join(' · '),
                              style: AppTextStyles.labelMuted,
                            ),
                          ],
                        ),
                      ),
                      if (!item.checked)
                        QuantityStepper(
                          label: sheetQtyLabel.isEmpty ? '1' : sheetQtyLabel,
                          onMinus: canDown
                              ? () {
                                  final next = shoppingQtyNext(
                                    sheetQty,
                                    item.unit,
                                    up: false,
                                    packSize: item.packSize,
                                  );
                                  if (next == null) return;
                                  HapticFeedback.selectionClick();
                                  setSheet(() => sheetQty = next);
                                }
                              : null,
                          onPlus: () {
                            final next = shoppingQtyNext(
                              sheetQty,
                              item.unit,
                              up: true,
                              packSize: item.packSize,
                            );
                            if (next == null) return;
                            HapticFeedback.selectionClick();
                            setSheet(() => sheetQty = next);
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    ctx.l.changePhoto.sentenceCase,
                    style: AppTextStyles.labelMuted.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        photoCard(
                          Icons.storefront_rounded,
                          ctx.l.phStore,
                          'store',
                          accent: true,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        photoCard(
                          Icons.photo_camera_outlined,
                          ctx.l.phCamera,
                          'camera',
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        photoCard(
                          Icons.photo_library_outlined,
                          ctx.l.phGallery,
                          'gallery',
                        ),
                      ],
                    ),
                  ),
                  if (countOpts.length >= 2) ...[
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      ctx.l.shopCountIn.sentenceCase,
                      style: AppTextStyles.labelMuted.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SegmentedPill(
                      labels: [for (final (_, label) in countOpts) label],
                      selected: countOpts
                          .indexWhere((o) => o.$1 == currentCount)
                          .clamp(0, countOpts.length - 1),
                      onChanged: (i) => Navigator.of(
                        ctx,
                      ).pop('count:${countOpts[i].$1.name}'),
                    ),
                  ],
                  if ((isMeasureUnit(item.unit) || _boxed(item)) &&
                      !isCondiment(item.name)) ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      decoration: AppTheme.surfaceDecoration(
                        radius: AppRadius.md,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        leading: Icon(
                          Icons.inventory_2_outlined,
                          color: AppColors.inkMuted,
                        ),
                        title: Text(ctx.l.shopPackSizeEdit),
                        trailing: Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.inkMuted,
                        ),
                        onTap: () => Navigator.of(ctx).pop('packsize'),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(ctx).pop('delete'),
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.expired,
                    ),
                    label: Text(ctx.l.shopRemoveFromList),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.expired,
                      backgroundColor: AppColors.card,
                      side: BorderSide(
                        color: AppColors.expired.withValues(alpha: 0.3),
                      ),
                      minimumSize: const Size.fromHeight(46),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (sheetQty != item.quantity && sheetQty != null && mounted) {
      await _setQuantity(item, sheetQty!);
    }
    if (!mounted || action == null) return;
    if (productPhotoActions.contains(action)) {
      await _setPhoto(item, action);
      return;
    }
    switch (action) {
      case 'delete':
        await _removeWithUndo([
          item,
        ], context.l.shopRemovedOne(shoppingCleanName(item.name)));
        break;
      case 'count:pack':
        await _setCountMode(item, CountMode.pack);
      case 'count:piece':
        await _setCountMode(item, CountMode.piece);
      case 'count:weight':
        await _setCountMode(item, CountMode.weight);
      case 'packsize':
        await _editPackSize(item);
      case 'rename':
        await _rename(item);
    }
  }

  /// Cambia el nombre de una fila ya en la lista.
  Future<void> _rename(ShoppingListItem item) async {
    final id = item.id;
    if (id == null) return;
    final controller = TextEditingController(
      text: shoppingCleanName(item.name),
    );
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        backgroundColor: AppColors.cream,
        title: Text(ctx.l.rename),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: ctx.l.name),
          onSubmitted: (v) => Navigator.of(ctx).pop(v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(ctx.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text),
            child: Text(ctx.l.save),
          ),
        ],
      ),
    );
    final clean = name?.trim() ?? '';
    if (clean.isEmpty || clean == shoppingCleanName(item.name) || !mounted) {
      return;
    }
    try {
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kShoppingTable,
          id: id,
          changes: {'name': clean},
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.couldNotUpdate))),
      );
    }
  }

  List<(CountMode, String)> _countOptionsFor(ShoppingListItem item) {
    if (item.quantity == null || isCondiment(item.name)) return const [];
    // Cualquier cosa con peso por pieza conocido (fruta, patatas, ajos,
    // lechuga…) se puede contar en piezas o a peso.
    final perPiece = pieceGrams(item.name) != null;
    final canPiece = perPiece || isPieceUnit(item.unit);
    final canWeight =
        isMeasureUnit(item.unit) || (perPiece && isPieceUnit(item.unit));
    final canPack =
        (canWeight &&
            (catalogKeyFor(_listStoreKey) != null ||
                CountPrefs.customPackOf(item.name, store: _listStoreKey) !=
                    null)) ||
        (_boxed(item) &&
            (catalogKeyFor(_listStoreKey) != null ||
                CountPrefs.customUnitPackOf(item.name, store: _listStoreKey) !=
                    null));
    return [
      if (canPack) (CountMode.pack, context.l.shopCountPack),
      if (canPiece) (CountMode.piece, context.l.shopCountPiece),
      if (canWeight) (CountMode.weight, context.l.shopCountWeight),
    ];
  }

  /// ¿Se cuenta [item] en unidades que vienen en cajas (huevos, coulants,
  /// yogures)? Lo que se pesa por piezas (patatas, ajos, fruta) no.
  static bool _boxed(ShoppingListItem item) =>
      isCountUnit(item.unit) && pieceGrams(item.name) == null;

  CountMode _currentCountMode(ShoppingListItem item) => item.packSize != null
      ? CountMode.pack
      : isPieceUnit(item.unit)
      ? CountMode.piece
      : CountMode.weight;

  /// "Lo que trae cada envase": el hogar corrige el envase del catálogo (o
  /// pone uno si el súper no lo tiene) y la fila pasa a contar envases.
  Future<void> _editPackSize(ShoppingListItem item) async {
    final pack = await askPackSize(
      context,
      name: shoppingCleanName(item.name),
      current:
          CountPrefs.customPackOf(item.name, store: _listStoreKey) ??
          switch (CountPrefs.customUnitPackOf(
            item.name,
            store: _listStoreKey,
          )) {
            final n? => (size: n, unit: CountPrefs.unitPack),
            null => null,
          },
      store: _listStoreKey,
    );
    if (pack == null || !mounted) return;
    try {
      await CountPrefs(
        _client,
      ).savePack(await _homeId(), item.name, pack, store: _listStoreKey);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.couldNotUpdate))),
      );
      return;
    }
    await _setCountMode(item, CountMode.pack);
  }

  /// Cambia cómo se cuenta [item] y lo recuerda para ese producto en el
  /// hogar: la próxima lista del plan y los envases ya salen así.
  Future<void> _setCountMode(ShoppingListItem item, CountMode mode) async {
    final id = item.id;
    if (id == null) return;
    final messenger = ScaffoldMessenger.of(context);
    final notFound = context.l.shopPackNotFound;
    final failed = context.l.couldNotUpdate;
    try {
      // En cajas de unidades (huevos) la línea sigue en unidades.
      final line = mode == CountMode.pack && _boxed(item)
          ? (quantity: item.quantity!, unit: item.unit!)
          : recountLine(
              item.name,
              item.quantity,
              item.unit,
              toPieces: mode == CountMode.piece,
            );
      if (line == null) return;
      double? pack;
      if (mode == CountMode.pack) {
        pack = await PlanShoppingService(
          _client,
        ).packSizeFor(item.name, line.unit, supermarketKey: _listStoreKey);
        if (pack == null) {
          messenger.showSnackBar(SnackBar(content: Text(notFound)));
          return;
        }
      }
      final homeId = await _homeId();
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kShoppingTable,
          id: id,
          changes: {
            'quantity': line.quantity,
            'unit': line.unit,
            'pack_size': pack,
          },
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      await CountPrefs(_client).save(homeId, item.name, mode);
      _countModes = {..._countModes, CountPrefs.key(item.name): mode};
      await _reload();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e, failed))));
    }
  }

  /// Cambia la foto del artículo (cámara, galería, súper, generada o dibujo).
  Future<void> _setPhoto(ShoppingListItem item, String action) async {
    if (item.id == null) return;
    try {
      final homeId = await _homeId();
      if (!mounted) return;
      final url = await pickProductPhoto(
        context,
        action,
        homeId: homeId,
        name: item.name,
        imageUrl: item.imageUrl,
        supermarketKey: _listStoreKey,
      );
      if (url == null) return;
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kShoppingTable,
          id: item.id!,
          changes: {'image_url': url},
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      // El producto elegido trae su precio: el "≈" se actualiza ya.
      _prices = await PriceMemory(_client).loadAll(homeId);
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotChangePhoto)),
        ),
      );
    }
  }

  /// Botón de elección de tipo (comida/hogar) para el diálogo de alta.
  Widget _typeChoice(
    String value,
    String label,
    IconData icon,
    String current,
    ValueChanged<String> onTap,
  ) {
    final selected = current == value;
    return GestureDetector(
      onTap: () => onTap(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.wood : AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected ? AppColors.woodDark : AppColors.wood,
            width: 1.3,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: AppColors.ink),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Dialog de alta manual: nombre + cantidad/unidad + tipo (comida/hogar).
  Future<void> _openAddItem() async {
    final nameCtrl = TextEditingController();
    final qtyCtrl = TextEditingController();
    final unitCtrl = TextEditingController();
    var itemType = 'comida';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialog) => AlertDialog(
            scrollable: true,
            backgroundColor: AppColors.cream,
            title: Text(context.l.shopAddToList),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Tipo: comida u hogar/limpieza. Decide a qué parte del
                // inventario irá al comprarlo.
                Row(
                  children: [
                    Expanded(
                      child: _typeChoice(
                        'comida',
                        context.l.shopTypeFood,
                        Icons.restaurant,
                        itemType,
                        (v) => setDialog(() => itemType = v),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _typeChoice(
                        'hogar',
                        context.l.shopTypeHome,
                        Icons.cleaning_services,
                        itemType,
                        (v) => setDialog(() => itemType = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: context.l.name,
                    hintText: context.l.product,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: qtyCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: context.l.quantity,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: unitCtrl,
                        decoration: InputDecoration(labelText: context.l.unit),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(context.l.cancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(context.l.add),
              ),
            ],
          ),
        );
      },
    );

    // Sin dispose(): showDialog vuelve antes de que acabe la animación de
    // cierre y los campos aún usan los controladores (pantalla roja
    // '_dependents.isEmpty'). Son locales y se liberan solos.
    if (confirmed != true) return;

    final name = nameCtrl.text.trim();
    final qty = double.tryParse(qtyCtrl.text.trim().replaceAll(',', '.'));
    final unit = unitCtrl.text.trim();

    if (name.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.nameEmpty)));
      return;
    }

    await _addItem(
      name: name,
      quantity: qty,
      unit: unit.isEmpty ? null : unit,
      itemType: itemType,
    );
  }

  /// Alta rápida desde el campo "Añadir producto": interpreta "2 kg tomates"
  /// y deduce si es comida o de hogar/limpieza por el nombre.
  Future<void> _quickAdd(String text) async {
    final entry = parseQuickAdd(text);
    if (entry == null) return;
    final cat = CategoryIcons.categoryFor(entry.name);
    final isHome = CategoryIcons.isHousehold(cat);
    await _addItem(
      name: entry.name,
      quantity: entry.quantity,
      unit: entry.unit,
      itemType: isHome ? 'hogar' : 'comida',
    );
  }

  /// Busca el producto en el súper principal y lo añade con su foto real.
  /// Si no se elige ninguno, se añade el texto tal cual (con foto
  /// representativa).
  Future<void> _searchProduct(String text) async {
    final entry = parseQuickAdd(text);
    final product = await showProductSearchSheet(
      context,
      initialQuery: entry?.name ?? text,
      supermarketKey: _listStoreKey,
    );
    if (!mounted) return;
    if (product == null) {
      if (text.trim().isNotEmpty) await _quickAdd(text);
      return;
    }
    final cat = CategoryIcons.categoryFor(product.name);
    final isHome = CategoryIcons.isHousehold(cat);
    // El envase del producto elegido. Sin unidad escrita, el número son
    // envases ("2 nata" = 2 briks); sin nada, uno.
    // Cajas de unidades (huevos de 12, coulants de 2): si no se escribió una
    // medida, se cuenta en unidades y la despensa recibe las de la caja.
    final units = entry?.unit == null || isCountUnit(entry?.unit)
        ? unitsPerCatalogPack(product)
        : null;
    if (units != null &&
        (isCountUnit(entry?.unit) || _countsInUnits(product))) {
      await _addItem(
        name: product.displayName,
        quantity: isCountUnit(entry?.unit)
            ? entry?.quantity
            : (entry?.quantity ?? 1) * units,
        unit: entry?.unit ?? 'unidades',
        itemType: isHome ? 'hogar' : 'comida',
        imageUrl: product.imageUrl,
        packSize: units,
      );
      return;
    }
    final pack = parsePackageQuantity(product.quantity);
    final unit =
        entry?.unit ??
        switch (pack?.unit) {
          'kg' || 'g' => 'g',
          null => null,
          _ => 'ml',
        };
    final packSize = packSizeIn(pack, unit);
    await _addItem(
      name: product.displayName,
      quantity: packSize == null || entry?.unit != null
          ? entry?.quantity
          : (entry?.quantity ?? 1) * packSize,
      unit: packSize == null ? entry?.unit : unit,
      itemType: isHome ? 'hogar' : 'comida',
      imageUrl: product.imageUrl,
      packSize: packSize,
    );
  }

  /// ¿El producto del súper se cuenta en unidades aunque traiga peso? Sí si
  /// el formato no dice peso ("12 ud") o el nombre dice las unidades
  /// ("Coulant 2 u. 160 g"); no en multipacks de bebida ("6 x 1 L").
  static bool _countsInUnits(SupermarketProduct product) {
    final pack =
        parsePackageQuantity(product.quantity) ??
        parsePackageQuantity(product.name);
    return pack == null || pack.unit == 'g' || pack.unit == 'kg';
  }

  /// Añade un producto a la lista activa (alta optimista, offline-first).
  /// Con [imageUrl] (producto elegido del súper) no se busca foto.
  Future<void> _addItem({
    required String name,
    double? quantity,
    String? unit,
    required String itemType,
    String? imageUrl,
    double? packSize,
  }) async {
    final qty = quantity;
    final productPhoto = imageUrl;
    try {
      final homeId = await _homeId();
      // La fila entra YA, con la foto elegida o sin foto. La del súper de
      // ESTA lista (cada lista puede ser de un súper distinto) y su precio se
      // buscan después y se ponen solas (antes se esperaba hasta 4 s).
      final imageUrl = productPhoto;
      if (productPhoto != null) {
        unawaited(
          FoodPhotoService(_client)
              .rememberPhoto(
                homeId: homeId,
                name: name,
                url: productPhoto,
                manual: true,
              )
              .catchError((_) {}),
        );
      }
      // Alta OPTIMISTA con id temporal local y created_at = ahora: la fila
      // aparece en la lista al instante (ordenada por fecha de creación) y se
      // enviará a Supabase al drenar la cola.
      final now = DateTime.now();
      final nowMillis = now.millisecondsSinceEpoch;
      final localId = newLocalId(nowMillis: nowMillis, seq: _nextSeq());
      // Lo de farmacia, a su pasillo si el hogar lo tiene.
      final catName =
          isPharmacyName(name) && _categoryIdForName(kPharmacyAisle) != null
          ? kPharmacyAisle
          : defaultCategoryFor(name, itemType: itemType);
      final item = ShoppingListItem(
        id: localId,
        homeId: homeId,
        name: name,
        quantity: qty,
        unit: unit,
        source: 'manual',
        createdAt: now,
        itemType: itemType,
        imageUrl: imageUrl,
        category: catName,
        categoryId: _categoryIdForName(catName),
        listId: _activeListId,
        packSize: packSize,
      );
      await _repo.applyLocalWrite(
        buildInsertOp(
          table: kShoppingTable,
          id: localId,
          payload: item.toCacheMap(),
          nowMillis: nowMillis,
          seq: _nextSeq(),
        ),
        awaitDrain: false,
      );
      await _reload();
      if (imageUrl == null) {
        unawaited(
          _photoForNewItem(
            homeId: homeId,
            localId: localId,
            item: item,
          ).catchError((_) {}),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotAdd)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Foto del envase y precio del súper para lo recién añadido, en segundo
  /// plano. Si el alta aún no ha salido, la foto viaja con ella; si ya salió,
  /// se pone en la fila del servidor.
  Future<void> _photoForNewItem({
    required String homeId,
    required String localId,
    required ShoppingListItem item,
  }) async {
    final resolved = await ProductPhotoResolver(_client)
        .resolveWithPrice(
          homeId: homeId,
          name: item.name,
          supermarketKey: _listStoreKey,
          // Acción directa de la persona: sin el límite de fondo.
          background: false,
        )
        .timeout(
          const Duration(seconds: 8),
          onTimeout: () => (url: null, price: null),
        );
    final price = resolved.price;
    if (price != null) {
      final mem = PriceMemory(_client);
      await mem.rememberCatalogPrice(homeId, item.name, price);
      _prices = await mem.loadAll(homeId);
    }
    final url = resolved.url;
    if (!mounted) return;
    if (url == null) {
      if (price != null) setState(() {});
      return;
    }
    var id = localId;
    if (!_repo.hasPendingFor(localId)) {
      // Ya está en el servidor con su id real: la fila más nueva con ese
      // nombre, en esa lista y aún sin foto.
      final rows = _rowsToItems(await _repo.readCached());
      final match = rows.reversed.where(
        (i) =>
            i.id != null &&
            !isLocalId(i.id!) &&
            i.name == item.name &&
            i.listId == item.listId &&
            i.imageUrl == null,
      );
      if (match.isEmpty) return;
      id = match.first.id!;
    }
    await _repo.applyLocalWrite(
      buildUpdateOp(
        table: kShoppingTable,
        id: id,
        changes: {'image_url': url},
        nowMillis: DateTime.now().millisecondsSinceEpoch,
        seq: _nextSeq(),
      ),
      awaitDrain: false,
    );
    if (mounted) await _reload();
  }

  /// Lunes de esta semana (igual que meal_plan_screen.dart).
  /// La compra sale de hoy y los 7 días siguientes, no de la semana en
  /// curso: el domingo se compra para la semana que viene, no para lo que
  /// ya se comió.
  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  Future<bool> _planHasMeals(String homeId, int days) async {
    String day(DateTime d) => d.toIso8601String().split('T').first;
    final rows = await _client
        .from('meal_plan_entries')
        .select('id')
        .eq('home_id', homeId)
        .gte('plan_date', day(_today))
        .lt('plan_date', day(_today.add(Duration(days: days))))
        .limit(1);
    return (rows as List).isNotEmpty;
  }

  /// Devuelve el id de la categoría del hogar cuyo nombre coincide (ignorando
  /// mayúsculas/acentos) con [name], o null si no existe (se tratará como "Sin
  /// categorizar"). Casa la categoría de texto por defecto con la fila sembrada.
  String? _categoryIdForName(String name) {
    final key = normalizeCategoryText(name);
    for (final c in _categories) {
      if (normalizeCategoryText(c.name) == key) return c.id;
    }
    return null;
  }

  /// Genera la lista desde el plan semanal: lo que piden las recetas menos
  /// lo que ya hay en casa, cada producto con su foto. Necesita conexión.
  Future<void> _generarDesdePlan() async {
    // Para hoy y mañana, 3 días o la semana: quien compra a menudo no quiere
    // la lista de toda la semana de golpe.
    final days = await showPlanRangeSheet(context);
    if (days == null || !mounted) return;
    setState(() => _generating = true);
    try {
      final homeId = await _homeId();
      final service = PlanShoppingService(_client);
      final added = await service.syncFromPlan(
        homeId: homeId,
        from: _today,
        to: _today.add(Duration(days: days)),
        listId: _activeListId,
      );
      // Sin nada que añadir: o ya está todo en casa, o el plan está vacío.
      final planEmpty = added.isEmpty && !await _planHasMeals(homeId, days);
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            planEmpty
                ? context.l.shopPlanEmpty
                : added.isEmpty
                ? context.l.shopPlanAllAtHome
                : context.l.shopAddedFromPlan(added.length),
          ),
        ),
      );
      // Las fotos que faltan se buscan después, sin bloquear la lista.
      if (added.any((i) => (i.imageUrl ?? '').isEmpty)) {
        service
            .fillMissingPhotos(
              homeId,
              added,
              supermarketKey: _listStoreKey,
              onFound: () {
                if (mounted) _refreshFromRemote();
              },
            )
            .then((n) {
              if (n > 0 && mounted) _reload();
            });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e)),
          backgroundColor: AppColors.expired,
        ),
      );
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // En la tienda, "atrás" sale del modo tienda en vez de cerrar la app.
    return PopScope(
      canPop: !_inStore,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _inStore) _toggleStore();
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: widget.embedded
            ? null
            : AppBar(title: Text(context.l.shopListTitle)),
        body: FadeFutureBuilder<List<ShoppingListItem>>(
          future: _itemsFuture,
          builder: (context, snapshot) {
            // El future solo cubre la primera carga desde la caché. Los cambios
            // posteriores llegan por setState en _shown: antes cada toque creaba
            // un Future nuevo y la lista entera se construía dos veces.
            final all = _shown ?? snapshot.data;
            if (all == null) {
              if (snapshot.hasError) {
                return ErrorView(error: snapshot.error);
              }
              return const ShoppingSkeleton();
            }
            if (all.isEmpty && !_remoteTried) return const ShoppingSkeleton();
            // Filtramos por la LISTA ACTIVA: list_id null = Lista principal.
            final items = all.where((i) => i.listId == _activeListId).toList();
            // Todo se queda en su sitio: lo marcado se tacha donde está y
            // solo sale de la lista al guardarlo en casa.
            final comprados = items.where((i) => i.checked).toList();

            // Compra terminada: hay items y todos están marcados. Mostramos a
            // Miau celebrando (rebote + confeti al vaciar). La detección de la
            // transición ya se hizo al resolver el fetch (gate puro); aquí solo
            // se CONSUME, para no repetir el confeti en cada rebuild.
            final porComprar = items.where((i) => !i.checked).toList();
            final compraTerminada = porComprar.isEmpty && comprados.isNotEmpty;
            final celebrar = _celebrationGate.consume();
            final est = _estimate(porComprar);

            final slivers = <Widget>[
              SliverToBoxAdapter(
                child: ShoppingSummaryHeader(
                  listName: _activeListName,
                  pending: porComprar.length,
                  done: comprados.length,
                  estimate: est?.total,
                  unpriced: est == null ? 0 : est.totalItems - est.priced,
                  generating: _generating,
                  onTapList: _openListsOverview,
                  onGenerate: _generarDesdePlan,
                  onOptions: _openViewOptions,
                  onShare: porComprar.isEmpty
                      ? null
                      : () => _shareList(porComprar),
                  // El súper de esta lista: es el de los precios y fotos.
                  storeLabel: _listStoreKey == null
                      ? null
                      : Supermarket.labelFor(_listStoreKey!),
                  storeLogo: switch (_listStoreKey) {
                    final k? when Supermarket.byKey(k) != null =>
                      SupermarketBadge(supermarket: Supermarket.byKey(k)!),
                    _ => null,
                  },
                  onTapStore: _pickSupermarket,
                  inStore: _inStore,
                  onToggleStore: _toggleStore,
                  onCompare: _inStore ? null : () => _compareStores(porComprar),
                  onScanTicket: _inStore ? null : _openScanTicket,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
              if (!_inStore)
                SliverToBoxAdapter(
                  child: ShoppingQuickAddBar(
                    onSubmit: _quickAdd,
                    onMore: _openAddItem,
                    onSearch: _searchProduct,
                  ),
                ),
              // En la tienda, a mano: pasar todo al carrito de un toque.
              if (_inStore && porComprar.length > 1)
                SliverToBoxAdapter(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: _checkAll,
                      icon: const Icon(Icons.done_all_rounded, size: 18),
                      label: Text(context.l.shopAllBought),
                    ),
                  ),
                ),
              if (_view.showSuggestions && !_inStore)
                SliverToBoxAdapter(child: _suggestions(items)),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
              if (items.isEmpty) SliverToBoxAdapter(child: _emptyState()),
              ..._buildVirtualListSlivers(items),
              // Debajo de la lista, para no empujar nada al marcar lo último.
              if (compraTerminada)
                SliverToBoxAdapter(
                  child: _CompraCelebracion(celebrar: celebrar),
                ),
            ];

            final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
            final showBar = comprados.isNotEmpty && !keyboardOpen;
            return Stack(
              children: [
                CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(16, 8, 16, 124),
                      sliver: SliverMainAxisGroup(slivers: slivers),
                    ),
                  ],
                ),
                if (showBar)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 92,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.cream.withValues(alpha: 0),
                              AppColors.cream.withValues(alpha: 0.92),
                              AppColors.cream,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 12,
                  child: _checkoutBar(comprados, visible: showBar),
                ),
                if (shouldShowPendingIndicator(_pendingCount))
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: showBar ? 90 : 16,
                    child: IgnorePointer(
                      child: PendingSyncIndicator(pendingCount: _pendingCount),
                    ),
                  ),
                if (_finishConfetti)
                  Positioned.fill(
                    child: ConfettiBurst(
                      onCompleted: () {
                        if (mounted) setState(() => _finishConfetti = false);
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Nombre visible de la lista ACTIVA ('Lista principal' si es la implícita).
  String get _activeListName {
    if (_activeListId == null) return context.l.shopMainList;
    for (final l in _lists) {
      if (l.id == _activeListId) return l.name;
    }
    return context.l.shopMainList;
  }

  /// Abre la vista general de listas (crear/elegir lista). Al volver, aplica la
  /// lista elegida como activa y refresca listas/categorías.
  Future<void> _openListsOverview() async {
    final selected = await Navigator.of(context).push<String?>(
      MaterialPageRoute(
        builder: (context) => ShoppingListsOverviewScreen(
          lists: _lists,
          activeListId: _activeListId,
        ),
      ),
    );
    if (!mounted) return;
    // El overview devuelve:
    //   - null  => back sin elegir: mantenemos la lista actual.
    //   - ''    => Lista principal (list_id null).
    //   - 'new:NOMBRE' => crear una lista nueva y activarla.
    //   - otro  => id de la lista elegida.
    if (selected != null) {
      if (selected.startsWith('new:')) {
        final name = selected.substring(4);
        final newId = await _createList(name);
        if (!mounted) return;
        setState(() => _activeListId = newId);
      } else {
        setState(() => _activeListId = selected.isEmpty ? null : selected);
      }
    }
    // Siempre recargamos por si se crearon listas nuevas.
    await _loadListsAndCategories();
    if (!mounted) return;
    await _reload();
  }

  /// Crea una lista nueva en el hogar (desde el overview). Devuelve su id o null
  /// si falla. Best-effort; muestra error amable si no se puede.
  Future<String?> _createList(String name, {String? color}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return null;
    try {
      final homeId = await _homeId();
      final inserted = await _client
          .from('shopping_lists')
          .insert(
            ShoppingList(
              homeId: homeId,
              name: trimmed,
              color: color,
            ).toInsertMap(),
          )
          .select('id')
          .single();
      return inserted['id'] as String?;
    } catch (e) {
      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotCreateList)),
          backgroundColor: AppColors.expired,
        ),
      );
      return null;
    }
  }

  /// Abre el gestor de categorías (crear, renombrar y reordenar). Al volver,
  /// recarga las categorías del hogar.
  Future<void> _openCategoriesManager() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ShoppingCategoriesScreen(
          categories: _categories,
          onCreate: _createCategory,
          onRename: _renameCategory,
          onReorder: _persistCategoryOrder,
        ),
      ),
    );
    if (!mounted) return;
    await _loadListsAndCategories();
  }

  /// Crea una categoría nueva al final del orden. Best-effort.
  Future<void> _createCategory(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    try {
      final homeId = await _homeId();
      final nextPos = _categories.length;
      await _client
          .from('shopping_categories')
          .insert(
            ShoppingCategory(
              homeId: homeId,
              name: trimmed,
              position: nextPos,
            ).toInsertMap(),
          );
    } catch (_) {
      // Silencioso: el gestor recargará y, si no apareció, la usuaria reintenta.
    }
  }

  /// Renombra una categoría existente. Best-effort.
  Future<void> _renameCategory(ShoppingCategory category, String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty || category.id == null) return;
    try {
      await _client
          .from('shopping_categories')
          .update({'name': trimmed})
          .eq('id', category.id!);
    } catch (_) {
      // Silencioso.
    }
  }

  /// Persiste el nuevo orden (position) de las categorías tras reordenar.
  /// Best-effort: actualiza fila a fila.
  Future<void> _persistCategoryOrder(List<ShoppingCategory> ordered) async {
    try {
      for (var i = 0; i < ordered.length; i++) {
        final c = ordered[i];
        if (c.id == null) continue;
        await _client
            .from('shopping_categories')
            .update({'position': i})
            .eq('id', c.id!);
      }
    } catch (_) {
      // Silencioso.
    }
  }

  // ---- Supermercado principal ---------------------------------------------

  Future<void> _loadSupermarkets() async {
    final r = await HomeSupermarkets(_client).load();
    if (!mounted) return;
    setState(() {
      _superHomeId = r.homeId;
      _superKeys = r.keys;
    });
    _fillPacks();
  }

  /// Busca en segundo plano el envase del súper de lo que aún no lo tiene
  /// (cada producto una vez por pantalla) y repinta al encontrarlo.
  final Set<String> _packTried = {};
  Map<String, CountMode> _countModes = const {};
  bool _fillingPacks = false;
  Future<void> _fillPacks() async {
    final shown = _shown;
    if (_fillingPacks || _superKeys.isEmpty || shown == null) return;
    final todo = [
      for (final i in shown)
        if (i.id != null &&
            !isLocalId(i.id!) &&
            i.packSize == null &&
            _packTried.add(i.id!))
          i,
    ];
    if (todo.isEmpty) return;
    _fillingPacks = true;
    try {
      final n = await PlanShoppingService(_client).fillPackSizes(
        todo,
        supermarketKey: _superKeys.first,
        modes: _countModes,
      );
      if (n > 0 && mounted) _refreshFromRemote();
    } finally {
      _fillingPacks = false;
    }
  }

  /// "¿Dónde sale más barata?": la lista pendiente en cada súper del país,
  /// con los catálogos y los precios de los tickets.
  Future<void> _compareStores(List<ShoppingListItem> items) async {
    if (items.isEmpty) return;
    final list = items.take(StoreComparisonService.maxItems).toList();
    // La misma cosa apuntada dos veces (de dos recetas) se compara una vez.
    final merged = mergeBasketItems([
      for (final i in list) (name: i.name, quantity: i.quantity, unit: i.unit),
    ]);
    final service = StoreComparisonService(_client);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StoreComparisonSheet(
        itemNames: [for (final i in merged.items) i.name],
        currentStore: _listStoreKey,
        homeStores: _superKeys,
        nearbyService: NearbyStoresService(),
        load: () => service.compare(merged.items, catalogSearchOrder(null)),
        loadForStores: (catalogs, {allowedHomeStores, includeTickets = true}) =>
            service.compare(
              merged.items,
              catalogs,
              allowedHomeStores: allowedHomeStores,
              includeTickets: includeTickets,
            ),
        onPickStore: (key) async {
          Navigator.of(ctx).pop();
          await _setPrimaryStore(key);
        },
        onSplitIntoTwoLists: (split) async {
          Navigator.of(ctx).pop();
          await _splitIntoTwoLists(list, merged.groups, split);
        },
      ),
    );
  }

  /// Crea o reutiliza una lista para el súper [storeKey].
  Future<String?> _findOrCreateStoreList(String storeKey) async {
    final key = homeKeyForCatalog(storeKey);
    final market = Supermarket.byKey(key);
    final label = market?.label ?? Supermarket.labelFor(key);
    final needle = label.trim().toLowerCase();
    for (final existing in _lists) {
      if (existing.id != null && existing.name.trim().toLowerCase() == needle) {
        return existing.id;
      }
    }
    final color = market == null
        ? null
        : '#${(market.brandColor & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
    return _createList(label, color: color);
  }

  /// Reparte los artículos comparados en 2 listas (una por súper del reparto),
  /// persistiendo el cambio de `list_id` offline-first con opción a deshacer.
  Future<void> _splitIntoTwoLists(
    List<ShoppingListItem> sourceItems,
    List<List<int>> groups,
    TwoStoreSplit split,
  ) async {
    final listAId = await _findOrCreateStoreList(split.storeA);
    final listBId = await _findOrCreateStoreList(split.storeB);
    if (listAId == null || listBId == null) return;

    final prevActive = _activeListId;
    final previous = <(ShoppingListItem item, String? listId)>[];
    final nowMillis = DateTime.now().millisecondsSinceEpoch;

    Future<void> moveLines(List<SplitLine> lines, String targetListId) async {
      for (final sl in lines) {
        if (sl.itemIndex < 0 || sl.itemIndex >= groups.length) continue;
        for (final at in groups[sl.itemIndex]) {
          final item = sourceItems[at];
          if (item.id == null || item.listId == targetListId) continue;
          previous.add((item, item.listId));
          await _repo.applyLocalWrite(
            buildUpdateOp(
              table: kShoppingTable,
              id: item.id!,
              changes: {'list_id': targetListId},
              nowMillis: nowMillis,
              seq: _nextSeq(),
            ),
          );
        }
      }
    }

    await moveLines(split.linesA, listAId);
    await moveLines(split.linesB, listBId);
    await _loadListsAndCategories();
    if (!mounted) return;
    setState(() => _activeListId = listAId);
    unawaited(_repo.tryDrain());
    await _reload();
    if (!mounted) return;

    final labelA = Supermarket.labelFor(homeKeyForCatalog(split.storeA));
    final labelB = Supermarket.labelFor(homeKeyForCatalog(split.storeB));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.l.shopCompareSplitDone(
            labelA,
            split.linesA.length,
            labelB,
            split.linesB.length,
          ),
        ),
        duration: const Duration(seconds: 6),
        persist: false,
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () async {
            final undoMs = DateTime.now().millisecondsSinceEpoch;
            for (final entry in previous) {
              await _repo.applyLocalWrite(
                buildUpdateOp(
                  table: kShoppingTable,
                  id: entry.$1.id!,
                  changes: {'list_id': entry.$2},
                  nowMillis: undoMs,
                  seq: _nextSeq(),
                ),
              );
            }
            if (!mounted) return;
            setState(() => _activeListId = prevActive);
            unawaited(_repo.tryDrain());
            await _reload();
          },
        ),
      ),
    );
  }

  /// Súpers del país, primero los del hogar.
  List<Supermarket> _storesForPicker() {
    final country = Supermarket.forCountry(HomeCountry.current.value.code);
    final home = [
      for (final k in _superKeys)
        for (final s in country)
          if (s.key == k) s,
    ];
    return [
      ...home,
      for (final s in country)
        if (!home.contains(s)) s,
    ];
  }

  /// Guarda [key] como súper principal del hogar.
  Future<void> _setPrimaryStore(String key) async {
    final homeId = _superHomeId;
    if (homeId == null) return;
    try {
      final next = await HomeSupermarkets(
        _client,
      ).setPrimary(homeId, _superKeys, key);
      if (mounted) setState(() => _superKeys = next);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.shopStoreSaveError)));
    }
  }

  /// Elige dónde se compra. Se guarda como súper principal del hogar: lo
  /// usan también la IA al crear recetas y "Descubrir".
  Future<void> _pickSupermarket() async {
    final current = _superKeys.isEmpty ? null : _superKeys.first;
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  context.l.shopRecipesUseStore,
                  style: TextStyle(color: AppColors.inkMuted),
                ),
              ),
              for (final s in _storesForPicker())
                ListTile(
                  leading: SupermarketBadge(supermarket: s, size: 36),
                  title: Text(s.label),
                  trailing: s.key == current
                      ? Icon(Icons.check, color: AppColors.sage)
                      : null,
                  onTap: () => Navigator.of(ctx).pop(s.key),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked == null || picked == current) return;
    await _setPrimaryStore(picked);
  }

  // ---- Vista: preferencias y opciones -------------------------------------

  Future<void> _loadViewPrefs() async {
    try {
      final raw = await OfflineProvider.instance.store.read(
        ShoppingViewPrefs.storageKey,
      );
      if (!mounted) return;
      setState(
        () => _view = raw == null || raw.isEmpty
            // Sin elegir nada aún: en filas, que aprovechan el ancho y no
            // cortan nombres. La cuadrícula se elige en las opciones.
            ? const ShoppingViewPrefs(grid: false)
            : ShoppingViewPrefs.decode(raw),
      );
    } catch (_) {
      // Sin almacenamiento: se queda la vista por defecto.
    }
  }

  void _setView(ShoppingViewPrefs next) {
    setState(() => _view = next);
    OfflineProvider.instance.store
        .write(ShoppingViewPrefs.storageKey, next.encode())
        .catchError((_) {});
  }

  /// Hoja de opciones: cómo se ve la lista y accesos a listas y categorías.
  /// Manda lo que falta por comprar como texto (WhatsApp, Telegram...),
  /// por pasillos en el orden del hogar.
  Future<void> _shareList(List<ShoppingListItem> items) async {
    final box = context.findRenderObject() as RenderBox?;
    (String, String) line(ShoppingListItem i) => (
      shoppingCleanName(i.name),
      shoppingQtyLabel(i.quantity, i.unit, packSize: i.packSize),
    );
    final List<(String, List<ShoppingListItem>)> groups = _categories.isEmpty
        ? [('', items)]
        : groupByHomeCategories(
            items,
            [for (final c in _categories) (id: c.id, name: c.name)],
            categoryIdOf: (i) => i.categoryId,
            categoryNameOf: (i) => i.category,
            nameOf: (i) => i.name,
          );
    final text = shoppingShareText(
      title: context.l.shopShareTitle(_activeListName),
      groups: [
        for (final (name, list) in groups)
          (name, [for (final i in list) line(i)]),
      ],
      footer: context.l.shopShareFooter,
    );
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: text,
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.shopShareCopied)));
    }
  }

  Future<void> _openViewOptions() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      // Sin esto la hoja se corta a media pantalla y se desborda.
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          void update(ShoppingViewPrefs next) {
            _setView(next);
            setSheet(() {});
          }

          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    title: Text(context.l.shopGroupByAisle),
                    subtitle: Text(context.l.shopGroupHint),
                    value: _view.groupByAisle,
                    onChanged: (v) => update(_view.copyWith(groupByAisle: v)),
                  ),
                  SwitchListTile(
                    title: Text(context.l.shopShowPhotos),
                    value: _view.showPhotos,
                    onChanged: (v) => update(_view.copyWith(showPhotos: v)),
                  ),
                  SwitchListTile(
                    title: Text(context.l.shopGridView),
                    subtitle: Text(context.l.shopGridHint),
                    value: _view.grid,
                    onChanged: (v) => update(_view.copyWith(grid: v)),
                  ),
                  SwitchListTile(
                    title: Text(context.l.shopShowSuggestions),
                    subtitle: Text(context.l.shopSuggestionsHint),
                    value: _view.showSuggestions,
                    onChanged: (v) =>
                        update(_view.copyWith(showSuggestions: v)),
                  ),
                  SwitchListTile(
                    title: Text(context.l.shopShowPrices),
                    value: _view.showPrices,
                    onChanged: (v) => update(_view.copyWith(showPrices: v)),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.done_all_rounded),
                    title: Text(context.l.shopAllBought),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _checkAll();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list_alt_rounded),
                    title: Text(context.l.shopMyLists),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _openListsOverview();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.category_outlined),
                    title: Text(context.l.categories),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _openCategoriesManager();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Cajas de unidades que se compran de cada producto de [items] (2 cajas
  /// de 6 huevos), por nombre.
  static int? Function(String) _boxesIn(List<ShoppingListItem> items) {
    final boxes = <String, int>{
      for (final i in items)
        if (isCountUnit(i.unit))
          i.name: ?shoppingPacks(i.quantity, i.unit, i.packSize),
    };
    return (name) => boxes[name];
  }

  /// Envase de cada producto a peso o volumen: el propio del hogar o el del
  /// súper apuntado en la fila. Así "2 × 1 L" de leche cuesta dos briks.
  static PackMeasure? Function(String) _packsIn(List<ShoppingListItem> items) {
    final packs = <String, PackMeasure>{};
    for (final i in items) {
      final size = i.packSize;
      if (size == null || size <= 0 || !isMeasureUnit(i.unit)) continue;
      final u = i.unit!.trim().toLowerCase();
      packs[i.name] = switch (u) {
        'kg' => (size: size * 1000, unit: 'g'),
        'l' || 'litro' || 'litros' => (size: size * 1000, unit: 'ml'),
        'ml' => (size: size, unit: 'ml'),
        _ => (size: size, unit: 'g'),
      };
    }
    return (name) => CountPrefs.customPackOf(name) ?? packs[name];
  }

  /// Coste estimado de lo pendiente (tickets o aproximado), o null si no
  /// conocemos ningún precio.
  CostEstimate? _estimate(List<ShoppingListItem> pendientes) {
    if (pendientes.isEmpty) return null;
    // Lo que el súper de la lista tiene, a precio de caja como el comparador.
    var fromStore = 0.0;
    var storePriced = 0;
    final rest = <ShoppingListItem>[];
    for (final i in pendientes) {
      final c = _storeCostOf(i);
      if (c != null) {
        fromStore += c;
        storePriced++;
      } else {
        rest.add(i);
      }
    }
    final est = PriceMemory.estimateCost(
      [
        for (final i in rest)
          (name: i.name, quantity: i.boughtQuantity, unit: i.unit),
      ],
      _prices,
      packOf: _packsIn(rest),
      boxesOf: _boxesIn(rest),
    );
    final priced = est.priced + storePriced;
    if (priced == 0) return null;
    return CostEstimate(
      total: est.total + fromStore,
      priced: priced,
      totalItems: pendientes.length,
    );
  }

  /// Foto de la línea: la que hizo la persona; si no, la del producto en el
  /// súper de la lista; si no, la guardada (sin fotos de banco).
  String? _photoUrlOf(ShoppingListItem i) {
    final own = i.imageUrl;
    if (own != null && own.contains('/storage/v1/')) return own;
    final store = _storeForList(i.listId);
    final fromStore = store == null
        ? null
        : _storePhotos[storeCostKey(store, (
            name: i.name,
            quantity: i.quantity,
            unit: i.unit,
          ))];
    if (fromStore != null) return fromStore;
    return isStockPhoto(own) ? null : own;
  }

  double? _storeCostOf(ShoppingListItem i) {
    final store = _storeForList(i.listId);
    if (store == null) return null;
    return _storeCosts[storeCostKey(store, (
      name: i.name,
      quantity: i.quantity,
      unit: i.unit,
    ))];
  }

  /// Carro de abajo: cuánto llevas y "Guardar en casa". Aparece con lo
  /// primero que marcas y no empuja la lista (va por encima, con hueco
  /// reservado abajo).
  Widget _checkoutBar(
    List<ShoppingListItem> comprados, {
    required bool visible,
  }) {
    final reduce = AppMotion.reduceMotionOf(context);
    final total = _estimate(comprados)?.total;
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0, 1.3),
        duration: AppMotion.effectiveDuration(
          AppMotion.normal,
          reduceMotion: reduce,
        ),
        curve: AppMotion.easeOut,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: AppMotion.effectiveDuration(
            AppMotion.fast,
            reduceMotion: reduce,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.panelEdge),
              boxShadow: AppElevation.level2,
            ),
            child: Row(
              children: [
                Tooltip(
                  message: context.l.shopScanTicket,
                  child: Semantics(
                    button: true,
                    label: context.l.shopScanTicket,
                    child: InkResponse(
                      onTap: _openScanTicket,
                      radius: 24,
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(
                          Icons.document_scanner_outlined,
                          color: AppColors.ink,
                          size: 21,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l.shopCartCount(comprados.length),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.ink,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (total != null)
                        Text(
                          '≈ ${money(total)}',
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.fade,
                          style: TextStyle(
                            color: AppColors.inkMuted,
                            fontSize: 13,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _finishing
                      ? null
                      : () => _finishShopping(comprados),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 46),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppColors.warm
                          ? AppRadius.mdRadius
                          : AppRadius.pillRadius,
                    ),
                  ),
                  child: Text(context.l.shopSaveToHome),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---- Secciones virtualizadas --------------------------------------------

  List<Widget> _buildVirtualListSlivers(List<ShoppingListItem> pendientes) {
    final rows = <_ShopRow>[];

    // Fichas (vista B): una sola cuadrícula ordenada por pasillo, sin
    // cabeceras que dejen filas de una ficha sola.
    final flatGrid = _view.grid && _view.groupByAisle;
    final flatItems = <ShoppingListItem>[];

    void addSectionNow({
      required String key,
      required String title,
      required int count,
      required bool complete,
      required IconData icon,
      required Color iconColor,
      required Color iconBg,
      required List<ShoppingListItem> items,
      required bool expanded,
      required VoidCallback onToggle,
      bool isCart = false,
    }) {
      rows.add(
        _ShopHeaderRow(
          sectionKey: key,
          title: title,
          count: count,
          complete: complete,
          icon: icon,
          iconColor: iconColor,
          iconBg: iconBg,
          expanded: expanded,
          isCart: isCart,
          onToggle: onToggle,
        ),
      );
      if (!expanded) return;
      if (!_view.grid) {
        for (var i = 0; i < items.length; i++) {
          rows.add(
            _ShopItemRow(
              item: items[i],
              isFirst: i == 0,
              isLast: i == items.length - 1,
            ),
          );
        }
      } else {
        // Estilo cálido: tres por fila, foto redonda (como la propuesta B).
        final cols = AppColors.warmLight ? 3 : 2;
        for (var i = 0; i < items.length; i += cols) {
          rows.add(
            _ShopGridPairRow(
              items: items.sublist(i, (i + cols).clamp(0, items.length)),
              columns: cols,
              hasPhoto: _view.showPhotos,
              isLast: i + cols >= items.length,
            ),
          );
        }
      }
    }

    void addSection({
      required String key,
      required String title,
      required int count,
      required bool complete,
      required IconData icon,
      required Color iconColor,
      required Color iconBg,
      required List<ShoppingListItem> items,
      required bool expanded,
      required VoidCallback onToggle,
    }) {
      if (flatGrid) {
        flatItems.addAll(items);
        return;
      }
      addSectionNow(
        key: key,
        title: title,
        count: count,
        complete: complete,
        icon: icon,
        iconColor: iconColor,
        iconBg: iconBg,
        items: items,
        expanded: expanded,
        onToggle: onToggle,
      );
    }

    if (pendientes.isNotEmpty) {
      if (!_view.groupByAisle) {
        const key = '_todo';
        final expanded = !(_catCollapsed[key] ?? false);
        addSection(
          key: key,
          title: context.l.shopToBuy,
          count: pendientes.where((i) => !i.checked).length,
          complete: pendientes.every((i) => i.checked),
          icon: Icons.shopping_basket_outlined,
          iconColor: SectionColors.of(AppSection.compra).color,
          iconBg: SectionColors.of(AppSection.compra).tint,
          items: pendientes,
          expanded: expanded,
          onToggle: () => setState(() => _catCollapsed[key] = expanded),
        );
      } else if (_categories.isEmpty) {
        final grupos = <FoodCategory, List<ShoppingListItem>>{};
        for (final item in pendientes) {
          final cat = CategoryIcons.categoryFor(item.name);
          grupos.putIfAbsent(cat, () => []).add(item);
        }
        for (final cat in FoodCategory.values) {
          final items = grupos[cat];
          if (items == null || items.isEmpty) continue;
          final style = CategoryIcons.styleForCategory(cat);
          final title = cat.label;
          final expanded = !(_catCollapsed[title] ?? false);
          addSection(
            key: 'aisle-$title',
            title: title,
            count: items.where((i) => !i.checked).length,
            complete: items.every((i) => i.checked),
            icon: style.icon,
            iconColor: style.foreground,
            iconBg: style.background,
            items: items,
            expanded: expanded,
            onToggle: () => setState(() => _catCollapsed[title] = expanded),
          );
        }
      } else {
        final grupos = groupByHomeCategories(
          pendientes,
          [for (final c in _categories) (id: c.id, name: c.name)],
          categoryIdOf: (i) => i.categoryId,
          categoryNameOf: (i) => i.category,
          nameOf: (i) => i.name,
        );
        for (final (name, items) in grupos) {
          final style = CategoryIcons.styleForCategory(
            CategoryIcons.categoryFor(name),
          );
          final expanded = !(_catCollapsed[name] ?? false);
          addSection(
            key: 'aisle-$name',
            title: name,
            count: items.where((i) => !i.checked).length,
            complete: items.every((i) => i.checked),
            icon: style.icon,
            iconColor: style.foreground,
            iconBg: style.background,
            items: items,
            expanded: expanded,
            onToggle: () => setState(() => _catCollapsed[name] = expanded),
          );
        }
      }
    }

    if (flatGrid && flatItems.isNotEmpty) {
      const key = '_todo';
      final expanded = !(_catCollapsed[key] ?? false);
      addSectionNow(
        key: key,
        title: context.l.shopToBuy,
        count: flatItems.where((i) => !i.checked).length,
        complete: flatItems.every((i) => i.checked),
        icon: Icons.shopping_basket_outlined,
        iconColor: SectionColors.of(AppSection.compra).color,
        iconBg: SectionColors.of(AppSection.compra).tint,
        items: flatItems,
        expanded: expanded,
        onToggle: () => setState(() => _catCollapsed[key] = expanded),
      );
    }

    if (rows.isEmpty) return const [];
    final packOf = _packsIn(pendientes);
    final boxesOf = _boxesIn(pendientes);
    // Cada fila lleva la clave de su producto y la lista la busca por clave:
    // si cambia algo arriba, las de debajo conservan su widget y su foto en
    // vez de reconstruirse (eso eran los cortes al marcar).
    final indexByKey = <Key, int>{
      for (var i = 0; i < rows.length; i++) rows[i].key: i,
    };
    return [
      SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => KeyedSubtree(
            key: rows[index].key,
            child: EnterItem(
              child: _buildShopRow(
                rows[index],
                packOf: packOf,
                boxesOf: boxesOf,
              ),
            ),
          ),
          childCount: rows.length,
          findChildIndexCallback: (key) => indexByKey[key],
        ),
      ),
    ];
  }

  Widget _buildShopRow(
    _ShopRow row, {
    required PackMeasure? Function(String) packOf,
    required int? Function(String) boxesOf,
  }) {
    switch (row) {
      case _ShopHeaderRow():
        if (row.isCart && !row.expanded) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Material(
              color: AppColors.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                side: BorderSide(color: AppColors.panelEdge),
              ),
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 2,
                ),
                child: ShoppingAisleHeader(
                  title: row.title,
                  count: row.count,
                  expanded: row.expanded,
                  complete: row.complete,
                  icon: row.icon,
                  iconColor: row.iconColor,
                  iconBackground: row.iconBg,
                  onToggle: row.onToggle,
                ),
              ),
            ),
          );
        }
        return ShoppingAisleHeader(
          title: row.title,
          count: row.count,
          expanded: row.expanded,
          complete: row.complete,
          icon: row.icon,
          iconColor: row.iconColor,
          iconBackground: row.iconBg,
          onToggle: row.onToggle,
        );
      case _ShopItemRow():
        final rounded = row.isFirst || row.isLast;
        final r = row.isFirst && row.isLast
            ? BorderRadius.circular(AppRadius.lg)
            : row.isFirst
            ? const BorderRadius.vertical(top: Radius.circular(AppRadius.lg))
            : row.isLast
            ? const BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg))
            : BorderRadius.zero;
        final innerR = row.isFirst && row.isLast
            ? BorderRadius.circular(AppRadius.lg - 1)
            : row.isFirst
            ? const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg - 1),
              )
            : BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg - 1));
        final content = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!row.isFirst)
              ColoredBox(
                color: AppColors.card,
                child: Divider(
                  height: 1,
                  indent: AppColors.warm ? 14 : 56,
                  endIndent: AppColors.warm ? 14 : 16,
                  color: AppColors.line,
                ),
              ),
            _buildRow(row.item, packOf: packOf, boxesOf: boxesOf),
          ],
        );
        return Padding(
          padding: EdgeInsets.only(bottom: row.isLast ? AppSpacing.lg : 0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.panelEdge,
              borderRadius: r,
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                1,
                row.isFirst ? 1 : 0,
                1,
                row.isLast ? 1 : 0,
              ),
              child: rounded
                  ? ClipRRect(borderRadius: innerR, child: content)
                  : content,
            ),
          ),
        );
      case _ShopGridPairRow():
        final compact = row.columns > 2;
        Widget tile(ShoppingListItem item) => ShoppingGridTile(
          key: ValueKey(item.id ?? item.name),
          name: shoppingCleanName(item.name),
          checked: item.checked,
          compact: compact,
          quantityLabel: shoppingQtyLabel(
            item.quantity,
            item.unit,
            packSize: item.packSize,
          ),
          price: _linePrice(item, packOf: packOf, boxesOf: boxesOf),
          photo: row.hasPhoto
              ? _photo(item, width: compact ? 64 : double.infinity)
              : null,
          onToggle: () => _toggleChecked(item, !item.checked),
          onLongPress: () => _openItemActions(item),
        );
        final slots = [
          for (var k = 0; k < row.columns; k++) ...[
            if (k > 0) const SizedBox(width: 10),
            Expanded(
              child: k < row.items.length
                  ? (row.hasPhoto
                        ? SizedBox(
                            height: compact ? 168 : 210,
                            child: tile(row.items[k]),
                          )
                        : tile(row.items[k]))
                  : const SizedBox.shrink(),
            ),
          ],
        ];
        return Padding(
          padding: EdgeInsets.only(bottom: row.isLast ? AppSpacing.lg : 10),
          child: row.hasPhoto
              ? Row(children: slots)
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: slots,
                  ),
                ),
        );
    }
  }

  /// Sugerencias para añadir de un toque, en dos pestañas: lo que te toca
  /// reponer según tus tickets (o, sin fechas, lo que más compras) y lo que
  /// se acabó en la despensa. Sin nada que sugerir no ocupa sitio.
  Widget _suggestions(List<ShoppingListItem> enLista) {
    final l = context.l;
    final inList = enLista
        .map((i) => i.name)
        .where((n) => !_justAdded.contains(n))
        .toList();
    // Tachar no cambia los nombres de la lista: no se recalcula en cada toque.
    final now = DateTime.now();
    final dueKey = Object.hash(
      identityHashCode(_purchases),
      now.year,
      now.month,
      now.day,
      Object.hashAll(inList),
    );
    if (dueKey != _dueKey) {
      _dueKey = dueKey;
      _due = dueProducts(_purchases, inList, now: now).toList();
    }
    final pendingNow = inList.map(normalizeCategoryText).toSet();
    // Lo de cada día que se acaba en dos días va primero: no puede faltar.
    final daily = [
      for (final d in _dailyLow)
        if (!pendingNow.contains(normalizeCategoryText(d.name)))
          (
            name: d.name,
            reason:
                normalizeCategoryText(d.name) ==
                    normalizeCategoryText(d.forItem)
                ? l.dlyShopDaily
                : l.dlyShopFor(d.forItem),
          ),
    ];
    final dailyKeys = {for (final d in daily) normalizeCategoryText(d.name)};
    List<({String name, String? reason})> due = [
      ...daily,
      for (final d in _due)
        if (!dailyKeys.contains(normalizeCategoryText(d.name)))
          (name: d.name, reason: l.shopEveryDays(d.everyDays)),
    ];
    final dueLabel = due.isEmpty ? l.shopUsual : l.shopSugDue;
    if (due.isEmpty) {
      due = [
        for (final n in usualProducts([
          for (final p in _prices.values)
            (name: p.displayName, times: p.samples),
        ], inList))
          (name: n, reason: null),
      ];
    }
    final pending = inList.map(normalizeCategoryText).toSet();
    final out = [
      for (final n in _outAtHome.toSet())
        if (!pending.contains(normalizeCategoryText(n)))
          (name: n, reason: l.shopOutAtHome),
    ];
    final tabs = [
      if (due.isNotEmpty) (label: dueLabel, items: due),
      if (out.isNotEmpty) (label: l.shopSugOut, items: out),
    ];
    if (tabs.isEmpty) return const SizedBox.shrink();
    final totalCount = {
      for (final t in tabs)
        for (final it in t.items) normalizeCategoryText(it.name),
    }.length;
    final tab = _sugTab.clamp(0, tabs.length - 1);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: AppColors.card,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              side: BorderSide(color: AppColors.panelEdge),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _sugExpanded = !_sugExpanded);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.history_rounded,
                      size: 20,
                      color: AppColors.warm
                          ? AppColors.ink
                          : SectionColors.of(AppSection.compra).text,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${tabs.map((t) => t.label).join(' · ')} ($totalCount)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppColors.warm
                            ? AppFonts.sans(fontSize: 15, color: AppColors.ink)
                            : AppTextStyles.label.copyWith(
                                color: AppColors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: _sugExpanded ? 0.5 : 0,
                      duration: AppMotion.fast,
                      child: Icon(
                        Icons.expand_more_rounded,
                        size: 20,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_sugExpanded) ...[
            const SizedBox(height: AppSpacing.sm),
            // Con una sola pestaña la cabecera ya dice qué es: sin chip repetido.
            if (tabs.length > 1) ...[
              Wrap(
                spacing: 8,
                children: [
                  for (var i = 0; i < tabs.length; i++)
                    ChoiceChip(
                      label: Text('${tabs[i].label} (${tabs[i].items.length})'),
                      selected: i == tab,
                      onSelected: (_) => setState(() {
                        _sugTab = i;
                        _sugAll = false;
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            Builder(
              builder: (context) {
                final items = tabs[tab].items;
                final perRow = _view.showPhotos ? 3 : 2;
                final limit = perRow * 2;
                final shown = _sugAll || items.length <= limit
                    ? items
                    : items.take(limit).toList();
                Widget card(int i) {
                  final s = shown[i];
                  final price = _view.showPrices
                      ? _prices[PriceMemory.keyFor(s.name)]?.bestPrice
                      : null;
                  return SuggestionCard(
                    expand: true,
                    name: s.name,
                    reason: s.reason,
                    price: price == null ? null : money(price),
                    added: _justAdded.contains(s.name),
                    onAdd: () => _addUsual(s.name),
                    photo: _view.showPhotos ? _suggestionPhoto(s.name) : null,
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var r = 0; r * perRow < shown.length; r++) ...[
                      if (r > 0) const SizedBox(height: 8),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var c = 0; c < perRow; c++) ...[
                              if (c > 0) const SizedBox(width: 8),
                              Expanded(
                                child: r * perRow + c < shown.length
                                    ? card(r * perRow + c)
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                    if (items.length > limit)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () => setState(() => _sugAll = !_sugAll),
                          child: Text(
                            _sugAll ? context.l.recLess : context.l.recMore,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  /// Foto del súper de una sugerencia, como las de la lista: la guardada
  /// sale ya y, si falta o no vale, se busca en segundo plano (una vez).
  /// Además trae el PRECIO real del catálogo cuando lo hay (resolveWithPrice,
  /// no photoFor): así el "≈" de la tarjeta sale como en el buscador manual y
  /// no con el precio inventado por categoría.
  Widget _suggestionPhoto(String name) {
    final key = FoodPhotoService.cacheKey(name);
    if (_suggestionPhotoAsked.add(key)) {
      _suggestionPhotos = _suggestionPhotos.then((_) async {
        try {
          final homeId = await _homeId();
          final resolved = await ProductPhotoResolver(_client).resolveWithPrice(
            homeId: homeId,
            name: name,
            supermarketKey: _listStoreKey,
            // "Te toca" es acción DIRECTA de la persona (sugerencia que pidió
            // ver): background: false, como el alta por nombre, para que la
            // foto+precio del catálogo no queden throttled en el bucket de fondo.
            background: false,
          );
          // Precio real del catálogo: se recuerda y se recargan los precios
          // para que el "≈" de la sugerencia deje de ser el aproximado por
          // categoría. Se calcula antes del setState (nunca arrow con Future).
          final price = resolved.price;
          Map<String, ProductPrice>? prices;
          if (price != null) {
            final mem = PriceMemory(_client);
            await mem.rememberCatalogPrice(homeId, name, price);
            prices = await mem.loadAll(homeId);
          }
          final url = resolved.url;
          if (!mounted) return;
          final sameUrl = url == null || url == _photoByName[key];
          if (sameUrl && prices == null) return;
          setState(() {
            if (!sameUrl) _photoByName = {..._photoByName, key: url};
            if (prices != null) _prices = prices;
          });
        } catch (_) {}
      });
    }
    final url = _photoByName[key];
    return FoodImage(
      name: name,
      imageUrl: isStockPhoto(url) ? null : url,
      photoOnly: true,
      illustrationFallback: true,
      fit: BoxFit.contain,
      width: double.infinity,
      height: double.infinity,
      radius: 10,
    );
  }

  /// Búsquedas de fotos de sugerencias, de una en una (no saturar el súper).
  final Set<String> _suggestionPhotoAsked = {};
  Future<void> _suggestionPhotos = Future.value();

  /// Añade un producto de "Lo habitual" y deja su chip con el check un
  /// momento, para seguir añadiendo sin perder el sitio.
  Future<void> _addUsual(String name) async {
    if (_justAdded.contains(name)) return;
    HapticFeedback.lightImpact();
    setState(() => _justAdded.add(name));
    Timer(const Duration(milliseconds: 1200), () {
      if (mounted && _justAdded.remove(name)) setState(() {});
    });
    await _quickAdd(name);
  }

  /// Quita [items] al momento y ofrece "Deshacer" (los vuelve a añadir tal
  /// cual estaban).
  Future<void> _removeWithUndo(
    List<ShoppingListItem> items,
    String message,
  ) async {
    final targets = items.where((i) => i.id != null).toList();
    if (targets.isEmpty) return;
    final ids = {for (final i in targets) i.id!};
    final current = _shown;
    if (current != null) {
      setState(() {
        _shown = [
          for (final i in current)
            if (!ids.contains(i.id)) i,
        ];
      });
    }
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l;
    try {
      for (final item in targets) {
        await _repo.applyLocalWrite(
          buildDeleteOp(
            table: kShoppingTable,
            id: item.id!,
            nowMillis: DateTime.now().millisecondsSinceEpoch,
            seq: _nextSeq(),
          ),
        );
      }
      await _reload();
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotRemove))),
      );
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          // Con acción Flutter la deja fija; que se vaya sola.
          persist: false,
          action: SnackBarAction(
            label: l.undo,
            onPressed: () => _restore(targets),
          ),
        ),
      );
  }

  /// Vuelve a añadir productos quitados (con ids locales nuevos).
  Future<void> _restore(List<ShoppingListItem> items) async {
    try {
      for (final item in items) {
        final nowMillis = DateTime.now().millisecondsSinceEpoch;
        final localId = newLocalId(nowMillis: nowMillis, seq: _nextSeq());
        await _repo.applyLocalWrite(
          buildInsertOp(
            table: kShoppingTable,
            id: localId,
            payload: {...item.toCacheMap(), 'id': localId},
            nowMillis: nowMillis,
            seq: _nextSeq(),
          ),
        );
      }
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.couldNotUndo))),
      );
    }
  }

  /// Precio estimado de la línea (tickets o aproximado), si se conoce.
  String? _linePrice(
    ShoppingListItem item, {
    PackMeasure? Function(String)? packOf,
    int? Function(String)? boxesOf,
  }) {
    if (!_view.showPrices) return null;
    // Igual marcado o no: si no, al echarlo al carro cambiaba el precio de
    // la fila y no cuadraba con lo que suma el carro.
    final fromStore = _storeCostOf(item);
    if (fromStore != null) return '≈ ${money(fromStore)}';
    final est = PriceMemory.estimateCost(
      [(name: item.name, quantity: item.boughtQuantity, unit: item.unit)],
      _prices,
      packOf: packOf ?? _packsIn([item]),
      boxesOf: boxesOf ?? _boxesIn([item]),
    );
    return est.priced == 0 ? null : '≈ ${money(est.total)}';
  }

  Widget _photo(ShoppingListItem item, {double width = 42}) => FoodImage(
    name: item.name,
    itemType: item.itemType,
    // Las fotos de banco salen al azar: hueco hasta que llegue la del súper.
    imageUrl: _photoUrlOf(item),
    // Prioridad a la foto real del catálogo; si no hay ninguna, la ilustración
    // cozy de categoría como último recurso (nunca un recuadro blanco).
    photoOnly: true,
    illustrationFallback: true,
    fit: BoxFit.contain,
    size: 42,
    width: width,
    height: width,
    radius: 10,
  );

  Widget _buildRow(
    ShoppingListItem item, {
    PackMeasure? Function(String)? packOf,
    int? Function(String)? boxesOf,
  }) {
    final done = item.checked;
    final photo = _photo(item);
    // Con envases, se dice para cuánto hacen falta si no es justo ("para
    // 350 ml"): así se entiende por qué son 2 briks.
    final need = item.boughtQuantity != item.quantity
        ? context.l.shopPackNeed(shoppingQtyLabel(item.quantity, item.unit))
        : null;
    final subtitle = [
      // Sin cortes dentro del precio: "≈ 0,25 €" no se parte en dos líneas.
      ?_linePrice(
        item,
        packOf: packOf,
        boxesOf: boxesOf,
      )?.replaceAll(' ', '\u00A0'),
      ?need,
      if (item.source == 'auto') context.l.shopFromPlan,
    ].join(' · ');
    return SwipeAction(
      key: ValueKey(item.id ?? item.name + item.hashCode.toString()),
      toLeft: done
          ? null
          : SwipeSide(
              icon: Icons.check_rounded,
              color: AppColors.done,
              label: context.l.shopToCart,
              onTrigger: () => _toggleChecked(item, true),
            ),
      child: ShoppingItemTile(
        name: shoppingCleanName(item.name),
        checked: done,
        quantityLabel: shoppingQtyLabel(
          item.quantity,
          item.unit,
          packSize: item.packSize,
        ),
        quantity: item.quantity,
        unit: item.unit,
        packSize: item.packSize,
        compactQuantity: true,
        quantityExpanded: item.id != null && _editingQtyId == item.id,
        onQuantityTap: () {
          HapticFeedback.selectionClick();
          setState(() => _editingQtyId = item.id);
        },
        onQuantityChanged: (q) => _setQuantity(item, q),
        subtitle: subtitle.isEmpty ? null : subtitle,
        onToggle: () => _toggleChecked(item, !done),
        onLongPress: () => _openItemActions(item),
        // Tocar la foto permite cambiarla (cámara, galería o súper).
        leading: !_view.showPhotos
            ? null
            : Semantics(
                button: true,
                label: context.l.changePhoto,
                child: GestureDetector(
                  onTap: () => _openItemActions(item),
                  child: photo,
                ),
              ),
      ),
    );
  }

  Widget _emptyState() {
    return EmptyState(
      image: 'assets/images/vacio_compra.png',
      title: context.l.shopEmptyTitle,
      message: context.l.shopEmptyHint,
      actionLabel: context.l.shopFromPlanAction,
      actionIcon: Icons.event_note_rounded,
      onAction: _generating ? null : _generarDesdePlan,
    );
  }
}

/// Celebración cuando no quedan items por comprar. Muestra la tarjeta de
/// "Compra completada" con Miau celebrando y, cuando [celebrar] es `true` (solo
/// en la TRANSICIÓN a 0 pendientes), un REBOTE ELÁSTICO de Miau MÁS un CONFETI
/// POR CÓDIGO (CustomPainter, sin paquete ni assets).
///
/// Respeta "reducir movimiento": con [AppMotion.reduceMotionOf] en `true`
/// muestra solo el estado final estático (Miau + tarjeta) sin rebote ni
/// confeti. El confeti se autodestruye al terminar el burst.
class _CompraCelebracion extends StatefulWidget {
  /// `true` únicamente en la transición a 0 pendientes: dispara rebote+confeti.
  /// `false` para mostrar la tarjeta ya asentada (p. ej. al volver al tab).
  final bool celebrar;
  const _CompraCelebracion({required this.celebrar});

  @override
  State<_CompraCelebracion> createState() => _CompraCelebracionState();
}

class _CompraCelebracionState extends State<_CompraCelebracion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  // Muestra el confeti mientras dura su burst; se apaga al completarse.
  bool _confetiActivo = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.slow,
      value: widget.celebrar ? 0 : 1,
    );
    // Rebote elástico de entrada de Miau.
    _scale = Tween<double>(
      begin: 0.6,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.celebrar && !AppMotion.reduceMotionOf(context)) {
      _confetiActivo = true;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotionOf(context);
    final animar = widget.celebrar && !reduceMotion;

    final gato = Image.asset(
      'assets/images/fin_compra.png',
      width: 84,
      height: 84,
      cacheWidth: 252,
      fit: BoxFit.contain,
    );
    final miau = animar ? ScaleTransition(scale: _scale, child: gato) : gato;

    final tarjeta = Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(radius: AppRadius.md),
      child: Row(
        children: [
          miau,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.shopDoneTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    color: AppColors.ink,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  context.l.shopDoneHint,
                  style: TextStyle(color: AppColors.ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // El confeti se dibuja ENCIMA de la tarjeta pero sin ocupar hueco ni
    // bloquear toques (IgnorePointer dentro de ConfettiBurst). Solo cuando
    // procede y no hay reduce-motion.
    if (!_confetiActivo || reduceMotion) return tarjeta;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        tarjeta,
        Positioned.fill(
          child: ConfettiBurst(
            onCompleted: () {
              if (mounted) setState(() => _confetiActivo = false);
            },
          ),
        ),
      ],
    );
  }
}

sealed class _ShopRow {
  const _ShopRow();

  /// Identidad estable de la fila (la de su producto o su pasillo).
  Key get key;
}

class _ShopHeaderRow extends _ShopRow {
  const _ShopHeaderRow({
    required this.sectionKey,
    required this.title,
    required this.count,
    required this.complete,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.expanded,
    required this.isCart,
    required this.onToggle,
  });

  final String sectionKey;
  final String title;
  final int count;
  final bool complete;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final bool expanded;
  final bool isCart;
  final VoidCallback onToggle;

  @override
  Key get key => ValueKey('h:$sectionKey');
}

class _ShopItemRow extends _ShopRow {
  const _ShopItemRow({
    required this.item,
    required this.isFirst,
    required this.isLast,
  });

  final ShoppingListItem item;
  final bool isFirst;
  final bool isLast;

  @override
  Key get key => ValueKey('i:${item.id ?? item.name}');
}

class _ShopGridPairRow extends _ShopRow {
  const _ShopGridPairRow({
    required this.items,
    required this.columns,
    required this.hasPhoto,
    required this.isLast,
  });

  /// De 1 a [columns] productos; los huecos de la última fila quedan vacíos.
  final List<ShoppingListItem> items;
  final int columns;
  final bool hasPhoto;
  final bool isLast;

  @override
  Key get key => ValueKey('g:${items.map((i) => i.id ?? i.name).join('|')}');
}
