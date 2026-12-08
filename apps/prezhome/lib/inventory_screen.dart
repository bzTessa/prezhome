import 'widgets/error_view.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'services/shelf_life_memory.dart';

import 'add_inventory_item_screen.dart';
import 'models/inventory_item.dart';
import 'models/recipe.dart';
import 'models/shopping_list_item.dart';
import 'pantry_photo_screen.dart';
import 'scan_barcode_screen.dart';
import 'services/count_prefs.dart';
import 'services/home_supermarkets.dart';
import 'services/offline_provider.dart';
import 'services/offline_repository.dart';
import 'services/daily_items.dart';
import 'services/pantry_usage.dart';
import 'services/product_photo_resolver.dart';
import 'services/proactive_suggestions_service.dart';
import 'services/taper_sync.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'widgets/empty_state.dart';
import 'widgets/food_category_icon.dart';
import 'widgets/list_skeleton.dart';
import 'widgets/miau_character.dart';
import 'widgets/skeleton.dart';
import 'utils/debouncer.dart';
import 'utils/offline_actions.dart';
import 'widgets/animations/staggered_entrance.dart';
import 'widgets/animations/swipe_action.dart';
import 'widgets/food_image.dart';
import 'widgets/freeze_dish_sheet.dart';
import 'widgets/product_photo_menu.dart';
import 'widgets/shopping/shopping_parts.dart';
import 'widgets/tactile_button.dart';
import 'utils/shopping_display.dart';
import 'widgets/pending_sync_indicator.dart';
import 'utils/friendly_error.dart';
import 'utils/kitchen_zones.dart';
import 'widgets/kitchen/kitchen_zones_grid.dart';
import 'widgets/kitchen/cabinet_zone_row.dart';
import 'widgets/animations/app_transitions.dart';
import 'discover_recipes_screen.dart';
import 'l10n/l10n.dart';
import 'widgets/hide_fab_on_scroll.dart';
import 'theme/soft_input_border.dart';

class InventoryScreen extends StatefulWidget {
  final bool embedded;
  const InventoryScreen({super.key, this.embedded = false});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // Repositorio offline-first COMPARTIDO del inventario (singleton): la caché y
  // la cola se comparten con la instancia gemela (embebida/ruta) y con el
  // _addToPantry de la lista de la compra.
  final OfflineRepository _repo = OfflineProvider.instance.inventory;

  late Future<List<InventoryItem>> _itemsFuture;

  // Nº de cambios pendientes de sincronizar, para el indicador discreto.
  int _pendingCount = 0;

  // Contador monótono para encolar/identificar ops de forma estable.
  int _opSeq = 0;

  // Zona que se ve: filterKey de [KitchenZone], o null hasta que se elige
  // (primera zona con productos).
  String? _sectionFilter;

  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';

  StreamSubscription<void>? _changesSub;

  // Convergencia con el servidor agrupada tras ráfagas de escrituras rápidas
  // (subir/bajar la cantidad varias veces seguidas). El cambio se ve al
  // instante por el stream de _repo.changes y se persiste en la cola offline;
  // el refresco de fondo se coalesce en una sola pasada cuando se deja de tocar
  // (anti-tirones del stepper, mismo patrón que la lista de la compra).
  final Debouncer _converge = Debouncer();

  @override
  void initState() {
    super.initState();
    // OFFLINE-FIRST: pintamos AL INSTANTE desde la caché local y, en paralelo,
    // refrescamos desde Supabase (que, al llegar, reemplaza la lista).
    _itemsFuture = _loadFromCache();
    _refreshFromRemote();
    _usePlanIngredients();
    _loadPacks();
    // Lo comprado en la lista entra por el mismo repositorio: repintamos al
    // momento aunque esta pestaña ya estuviera abierta.
    _changesSub = _repo.changes.listen((_) async {
      final items = _rowsToItems(await _repo.readCached());
      if (!mounted) return;
      setState(() {
        _itemsFuture = Future.value(items);
        _pendingCount = _repo.pendingCount;
      });
    });
  }

  /// Lo que trae cada envase según el hogar, para que el − / + vaya de
  /// envase en envase.
  Future<void> _loadPacks() async {
    try {
      await CountPrefs(Supabase.instance.client).load(await _homeId());
      if (mounted) setState(() {});
    } catch (_) {}
  }

  @override
  void dispose() {
    _changesSub?.cancel();
    _converge.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  /// Agrupa la convergencia con el servidor tras ráfagas de escrituras rápidas
  /// (p. ej. +/- de la cantidad varias veces seguidas). El cambio ya se ha visto
  /// al instante (stream de _repo.changes) y persistido en la cola offline; aquí
  /// solo coalescemos el refresco para que NO se re-lea el inventario entero en
  /// cada toque (eso era lo que daba tirones). Varias llamadas seguidas
  /// programan un único refresco tras el último toque. Guarda contra
  /// setState-después-de-dispose comprobando mounted.
  void _scheduleConverge() {
    _converge.run(() {
      if (mounted) _refreshFromRemote();
    });
  }

  /// Quita de la despensa lo que se ha usado en las comidas del plan que ya
  /// han pasado y lo avisa.
  Future<void> _usePlanIngredients() async {
    final client = Supabase.instance.client;
    final drank = await DailyItems(client).syncConsumption();
    if (drank > 0 && mounted) await _reload();
    final cooked = await PantryUsage.syncPlan(client);
    if (cooked.isEmpty || !mounted) return;
    await _reload();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          cooked.length == 1
              ? context.l.panUsedInOne(cooked.first)
              : context.l.panUsedInMany(cooked.length),
        ),
        persist: false,
        action: SnackBarAction(label: context.l.view, onPressed: _openHistory),
      ),
    );
  }

  /// Siguiente número de secuencia para encolar/identificar ops de forma
  /// estable (monótono mientras viva la pantalla).
  int _nextSeq() => _opSeq++;

  /// Convierte filas crudas (caché o remoto) en modelos, con el MISMO orden que
  /// la consulta original: por fecha de creación descendente (lo más nuevo
  /// arriba). created_at no está en el modelo, así que ordenamos sobre la fila
  /// cruda; las filas sin fecha quedan al final de forma estable.
  List<InventoryItem> _rowsToItems(List<Map<String, dynamic>> rows) {
    final sorted = List<Map<String, dynamic>>.from(rows);
    sorted.sort((a, b) {
      final da = _rowCreatedAt(a);
      final db = _rowCreatedAt(b);
      if (da == null && db == null) return 0;
      if (da == null) return 1;
      if (db == null) return -1;
      return db.compareTo(da); // descendente
    });
    // Filas a medias (sin nombre) no se pintan: serían de un cambio local
    // incompleto.
    return sorted
        .where((r) => (r['name'] ?? '').toString().trim().isNotEmpty)
        .map(InventoryItem.fromMap)
        .toList();
  }

  /// Lee created_at de una fila cruda (ISO-8601 o DateTime). Null si falta.
  DateTime? _rowCreatedAt(Map<String, dynamic> row) {
    final raw = row['created_at'];
    if (raw is DateTime) return raw;
    if (raw is String && raw.isNotEmpty) return DateTime.tryParse(raw);
    return null;
  }

  /// Carga INSTANTÁNEA desde la caché local (último estado + ops pendientes).
  Future<List<InventoryItem>> _loadFromCache() async {
    final rows = await _repo.readCached();
    _pendingCount = _repo.pendingCount;
    return _rowsToItems(rows);
  }

  /// Refresca desde Supabase (fetch + merge con pendientes + guardar caché) e
  /// intenta drenar la cola si hay red. Si falla (sin cobertura) nos quedamos
  /// con la caché. setState con cuerpo de bloque (nunca arrow con Future).
  Future<void> _refreshFromRemote() async {
    try {
      // Antes de leer, que estén los tápers de la cocina en lote al día.
      await TaperSync.sync(Supabase.instance.client);
      final rows = await _repo.refreshFromRemote();
      var items = _rowsToItems(rows);
      if (await _mergeDuplicates(items)) {
        // Acabamos de leer de la nube, así que hay red: se envía ya la unión
        // de repetidos para que no salga el aviso de "sin conexión".
        await _repo.tryDrain(force: true);
        items = _rowsToItems(await _repo.readCached());
      }
      unawaited(_recheckOldPhotos(rows));
      if (!mounted) return;
      final pending = _repo.pendingCount;
      setState(() {
        _itemsFuture = Future.value(items);
        _pendingCount = pending;
      });
    } catch (_) {
      // Sin conexión: conservamos lo pintado desde la caché.
    }
  }

  bool _photosRechecked = false;

  /// "Para gastar ya" enseña 4; con "Más" salen todos.
  bool _urgentAll = false;

  /// Las fotos de OFF a veces eran otro producto (vinagre por vino): se
  /// comprueban y, si no son ese producto, se cambian o se quitan.
  Future<void> _recheckOldPhotos(List<Map<String, dynamic>> rows) async {
    if (_photosRechecked) return;
    _photosRechecked = true;
    final old = [
      for (final r in rows)
        if (isSharablePhoto((r['image_url'] ?? '').toString())) r,
    ];
    if (old.isEmpty) return;
    try {
      final homeId = await _homeId();
      final resolver = ProductPhotoResolver(Supabase.instance.client);
      // Cada cambio repinta solo (OfflineRepository.changes).
      for (final r in old) {
        final id = r['id']?.toString();
        if (id == null || isLocalId(id)) continue;
        final name = r['name'].toString();
        final current = r['image_url'].toString();
        if (await resolver.photoMatches(name, current) != false) continue;
        final url = await resolver.photoFor(
          homeId: homeId,
          name: r['name'].toString(),
        );
        // Nunca se borra una foto buena con null: si la búsqueda no encuentra
        // nada, se deja la que había (mejor una foto aproximada que un hueco).
        final next = photoUpdateOrNull(current, url);
        if (next == null) continue;
        await _repo.applyLocalWrite(
          buildUpdateOp(
            table: kInventoryTable,
            id: id,
            changes: {'image_url': next},
            nowMillis: DateTime.now().millisecondsSinceEpoch,
            seq: _nextSeq(),
          ),
        );
      }
    } catch (_) {
      // Sin red se revisa la próxima vez.
      _photosRechecked = false;
    }
  }

  /// Une los productos repetidos (p. ej. el mismo jamón comprado tres veces)
  /// en uno solo con la cantidad sumada. Devuelve si cambió algo.
  Future<bool> _mergeDuplicates(List<InventoryItem> items) async {
    final merges = findPantryDuplicates(items);
    for (final m in merges) {
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: m.keep.id,
          changes: {
            'quantity': m.quantity,
            'expiration_date': m.expirationDate
                ?.toIso8601String()
                .split('T')
                .first,
          },
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      for (final id in m.removeIds) {
        await _repo.applyLocalWrite(
          buildDeleteOp(
            table: kInventoryTable,
            id: id,
            nowMillis: DateTime.now().millisecondsSinceEpoch,
            seq: _nextSeq(),
          ),
        );
      }
    }
    return merges.isNotEmpty;
  }

  /// Recarga tras una escritura optimista: repinta al instante desde la caché y
  /// refresca en segundo plano. setState con cuerpo de bloque.
  Future<void> _reload() async {
    final rows = await _repo.readCached();
    final items = _rowsToItems(rows);
    final pending = _repo.pendingCount;
    if (!mounted) return;
    setState(() {
      _itemsFuture = Future.value(items);
      _pendingCount = pending;
    });
    _refreshFromRemote();
  }

  Future<void> _deleteItem(InventoryItem item) async {
    try {
      // Delete OPTIMISTA por el repositorio: desaparece al instante y se envía
      // al drenar. Si el id era local (insert sin sincronizar), la cola colapsa
      // ambas ops y no manda nada al servidor.
      await _repo.applyLocalWrite(
        buildDeleteOp(
          table: kInventoryTable,
          id: item.id,
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      await _reload();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.couldNotDelete)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    }
  }

  /// Alterna el flag "siempre en casa" (is_staple) de un item para que la
  /// usuaria pueda gestionar sus basicos de un vistazo desde el inventario.
  Future<void> _toggleStaple(InventoryItem item, bool value) async {
    try {
      // UPDATE OPTIMISTA de is_staple vía el repositorio.
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: {'is_staple': value},
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            value
                ? context.l.panNoLongerShop(item.name)
                : context.l.panBackToShop(item.name),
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
    }
  }

  /// Marca un alimento como "agotado": pone su cantidad a 0 (UPDATE optimista
  /// vía la capa offline-first, igual que [_toggleStaple]) y, si además es un
  /// BÁSICO ("siempre en casa"), lo repone automáticamente en la lista de la
  /// compra con el motor predictivo local (FEAT-002), deduplicando por nombre.
  ///
  /// Todas las escrituras pasan por applyLocalWrite (inventario y compra), de
  /// modo que funciona sin conexión: se encolan y la UI repinta al instante.
  /// setState con cuerpo de bloque (nunca arrow con Future).
  Future<void> _markDepleted(InventoryItem item) async {
    // Guardamos la cantidad previa para poder restaurarla con "Deshacer".
    final previousQty = item.quantity;

    // (1) UPDATE OPTIMISTA de la cantidad a 0 vía el repositorio del
    // inventario (mismo patrón exacto que _toggleStaple). Si ESTE paso falla,
    // no se ha escrito nada: el mensaje refleja justo eso.
    try {
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: {'quantity': 0},
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            friendlyError(e, context.l.panCouldNotMarkOut(item.name)),
          ),
          backgroundColor: AppColors.expired,
        ),
      );
      return;
    }

    // (2) Reposición inteligente SOLO para básicos agotados. La regla la
    // decide el servicio puro (isDepletedStaple) para que UI y motor usen el
    // mismo criterio testeado.
    if (!isDepletedStaple(item.isStaple, 0)) {
      if (!mounted) return;
      // No es básico: dejamos la cantidad a 0 sin tocar la compra y avisamos
      // de forma simple.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l.panMarkedOut(item.name))),
      );
      return;
    }

    // La despensa YA se actualizó con éxito; si la reposición falla, el
    // mensaje debe dejar claro que lo que no pudo completarse fue añadirlo a
    // la compra (no confundirlo con el agotado, que sí quedó registrado).
    try {
      await _restockDepletedStaple(item, previousQty: previousQty);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.panOutNotAdded(item.name))),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Reponer un básico agotado en la lista de la compra: construye el
  /// ShoppingListItem con el motor puro (source 'auto', dedup por nombre contra
  /// la compra cacheada) y, si procede, lo inserta vía la capa offline-first
  /// (mismo patrón que _addToPantry pero en sentido despensa -> compra).
  Future<void> _restockDepletedStaple(
    InventoryItem item, {
    required double previousQty,
  }) async {
    // home_id del hogar: lo tomamos del PROPIO item agotado (item.homeId), que
    // ya viene de la caché offline-first (home_id de su fila), así la
    // reposición no depende de red. Es correcto porque el item pertenece al
    // hogar del usuario y la línea de la compra debe ir a ese mismo hogar. Solo
    // si por algún motivo llegara vacío (dato incompleto) caemos al helper de
    // red _homeId() como último recurso.
    final homeId = item.homeId.isNotEmpty ? item.homeId : await _homeId();

    // Nombres ya presentes en la compra (caché incluye ops pendientes) para
    // deduplicar y no crear líneas repetidas.
    final shoppingRepo = OfflineProvider.instance.shopping;
    final existingRows = await shoppingRepo.readCached();
    final existingNames = existingRows
        .map((m) => (m['name'] ?? '').toString())
        .where((n) => n.isNotEmpty);

    final restock = buildRestockItem(
      homeId: homeId,
      name: item.name,
      itemType: item.itemType,
      category: item.category,
      unit: item.unit,
      imageUrl: item.imageUrl,
      existingShoppingNames: existingNames,
    );

    if (restock == null) {
      // Ya estaba en la compra: nada que insertar, pero confirmamos el agotado.
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l.panAlreadyInList(item.name))),
      );
      return;
    }

    // Insert OPTIMISTA con id temporal local, igual que _addToPantry: se
    // reconstruye el item con el localId antes de cachear (toCacheMap incluye id).
    final now = DateTime.now().millisecondsSinceEpoch;
    final localId = newLocalId(nowMillis: now, seq: _nextSeq());
    final withId = ShoppingListItem(
      id: localId,
      homeId: restock.homeId,
      name: restock.name,
      quantity: restock.quantity,
      unit: restock.unit,
      checked: restock.checked,
      source: restock.source,
      itemType: restock.itemType,
      category: restock.category,
      imageUrl: restock.imageUrl,
    );
    await shoppingRepo.applyLocalWrite(
      buildInsertOp(
        table: kShoppingTable,
        id: localId,
        payload: withId.toCacheMap(),
        nowMillis: now,
        seq: _nextSeq(),
      ),
    );

    if (!mounted) return;
    // SnackBar cozy con acción Deshacer: borra de la compra el item recién
    // creado y restaura la cantidad previa del inventario (ambas por la capa
    // offline-first).
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l.panAddedToShop(item.name)),
        // Con acción Flutter la deja fija; que se vaya sola.
        persist: false,
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () => _undoRestock(
            item: item,
            shoppingLocalId: localId,
            previousQty: previousQty,
          ),
        ),
      ),
    );
  }

  /// Revierte una reposición automática: borra de la compra la línea insertada
  /// y restaura la cantidad previa del item en el inventario. Ambas escrituras
  /// pasan por applyLocalWrite. setState con cuerpo de bloque (vía _reload).
  Future<void> _undoRestock({
    required InventoryItem item,
    required String shoppingLocalId,
    required double previousQty,
  }) async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      await OfflineProvider.instance.shopping.applyLocalWrite(
        buildDeleteOp(
          table: kShoppingTable,
          id: shoppingLocalId,
          nowMillis: now,
          seq: _nextSeq(),
        ),
      );
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: {'quantity': previousQty},
          nowMillis: now,
          seq: _nextSeq(),
        ),
      );
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotUndo)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Obtiene el home_id del usuario autenticado leyendo su perfil (mismo helper
  /// que _homeId() en shopping_list_screen.dart).
  Future<String> _homeId() async {
    final client = Supabase.instance.client;
    final user = client.auth.currentUser;
    if (user == null) throw 'No hay usuario autenticado';
    final profile = await client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .single();
    final homeId = profile['home_id'] as String?;
    if (homeId == null) throw 'El usuario no esta asignado a ningun hogar.';
    return homeId;
  }

  Future<void> _openAddItem() async {
    // La pantalla de alta devuelve el item construido (o null si se cancela);
    // aquí lo aplicamos de forma optimista + encolamos.
    final result = await Navigator.of(context).push<InventoryItem>(
      MaterialPageRoute(builder: (_) => const AddInventoryItemScreen()),
    );
    if (result != null) await _applyUpsert(result, editing: false);
  }

  /// Abre el escáner de código de barras. La pantalla de escaneo busca el
  /// producto en Open Food Facts y navega al formulario de alta (precargado o
  /// vacío); el item construido vuelve aquí como resultado y se aplica con el
  /// MISMO camino optimista que el alta manual.
  /// Hoja con las formas de añadir: a mano o escaneando el código de barras.
  Future<void> _openAddOptions() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_note_rounded),
              title: Text(context.l.panAddManual),
              onTap: () => Navigator.of(ctx).pop('manual'),
            ),
            ListTile(
              leading: const Icon(Icons.qr_code_scanner_rounded),
              title: Text(context.l.panScanBarcode),
              onTap: () => Navigator.of(ctx).pop('scan'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(context.l.ppMenu),
              subtitle: Text(context.l.ppMenuHint),
              onTap: () => Navigator.of(ctx).pop('photo'),
            ),
            ListTile(
              leading: const Icon(Icons.ac_unit),
              title: Text(context.l.panFreezeDish),
              subtitle: Text(context.l.panFreezeDishHint),
              onTap: () => Navigator.of(ctx).pop('dish'),
            ),
          ],
        ),
      ),
    );
    if (choice == 'manual') await _openAddItem();
    if (choice == 'scan') await _openScanBarcode();
    if (choice == 'dish') await _addFrozenDish();
    if (choice == 'photo') await _openPantryPhoto();
  }

  /// Foto de la nevera o la despensa: lo guardado llega por la caché offline.
  Future<void> _openPantryPhoto() async {
    final saved = await Navigator.of(
      context,
    ).push<int>(MaterialPageRoute(builder: (_) => const PantryPhotoScreen()));
    if (!mounted || saved == null || saved == 0) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l.ppAdded(saved))));
  }

  /// Plato ya cocinado al congelador, enlazado a su receta para que el plan
  /// de comidas lo use. Las recetas congelables salen primero.
  Future<void> _addFrozenDish() async {
    final List<Recipe> recipes;
    try {
      final rows = await Supabase.instance.client
          .from('recipes')
          .select()
          .order('title');
      recipes = [for (final r in rows as List) Recipe.fromMap(r)]
        ..sort((a, b) => (b.freezesWell ? 1 : 0) - (a.freezesWell ? 1 : 0));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
      return;
    }
    if (!mounted) return;
    if (recipes.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.panSaveRecipeFirst)));
      return;
    }
    final recipe = await showModalBottomSheet<Recipe>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.7,
          ),
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  context.l.panWhichDish,
                  style: AppTextStyles.sheetTitle,
                ),
              ),
              for (final r in recipes)
                ListTile(
                  title: Text(r.title),
                  trailing: r.freezesWell
                      ? Icon(Icons.ac_unit, size: 18, color: AppColors.sage)
                      : null,
                  onTap: () => Navigator.of(ctx).pop(r),
                ),
            ],
          ),
        ),
      ),
    );
    if (recipe == null || !mounted) return;
    final servings = await askFreezeServings(
      context,
      recipe: recipe,
      initial: recipe.servings,
      title: context.l.panHowManyServings,
    );
    if (servings == null || !mounted) return;
    final String homeId;
    try {
      homeId = await _homeId();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
      return;
    }
    await _applyUpsert(
      frozenDishItem(recipe, servings, homeId: homeId),
      editing: false,
    );
  }

  Future<void> _openScanBarcode() async {
    final result = await Navigator.of(context).push<InventoryItem>(
      MaterialPageRoute(builder: (_) => const ScanBarcodeScreen()),
    );
    if (result != null) await _applyUpsert(result, editing: false);
  }

  /// Aplica un alta/edición de inventario de forma OPTIMISTA: para un alta
  /// nueva genera un id temporal local e INSERTA; para una edición, UPDATE
  /// sobre el id real. En ambos casos la UI refleja el cambio al instante y la
  /// cola lo envía a Supabase en segundo plano.
  Future<void> _applyUpsert(InventoryItem item, {required bool editing}) async {
    final nowMillis = DateTime.now().millisecondsSinceEpoch;
    if (editing && item.id.isNotEmpty) {
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: item.toCacheMap(),
          nowMillis: nowMillis,
          seq: _nextSeq(),
        ),
      );
    } else {
      final localId = newLocalId(nowMillis: nowMillis, seq: _nextSeq());
      final withId = InventoryItem(
        id: localId,
        homeId: item.homeId,
        name: item.name,
        category: item.category,
        itemType: item.itemType,
        quantity: item.quantity,
        unit: item.unit,
        expirationDate: item.expirationDate,
        isStaple: item.isStaple,
        kind: item.kind,
        recipeId: item.recipeId,
        servings: item.servings,
        frozenOn: item.frozenOn,
        bestBefore: item.bestBefore,
        imageUrl: item.imageUrl,
      );
      await _repo.applyLocalWrite(
        buildInsertOp(
          table: kInventoryTable,
          id: localId,
          payload: withId.toCacheMap(),
          nowMillis: nowMillis,
          seq: _nextSeq(),
        ),
      );
    }
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    return HideFabOnScroll(
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: widget.embedded
            ? null
            : AppBar(
                title: Text(
                  context.l.panTitle,
                  style: TextStyle(
                    color: AppColors.ink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: AppColors.cream,
                elevation: 0,
                iconTheme: IconThemeData(color: AppColors.ink),
              ),
        // En modo embebido (Compra > En casa), el "+" vive en cabecera y en la
        // barra inferior global para no solapar botones flotantes.
        floatingActionButton: widget.embedded
            ? null
            : HideFabOnScroll.fab(
                FloatingActionButton(
                  heroTag: 'fab-inventory',
                  onPressed: _openAddOptions,
                  tooltip: context.l.panAddTooltip,
                  child: const Icon(Icons.add_rounded, size: 30),
                ),
              ),
        body: FadeFutureBuilder<List<InventoryItem>>(
          future: _itemsFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData &&
                snapshot.connectionState == ConnectionState.waiting) {
              return const PantrySkeleton();
            }
            if (snapshot.hasError) {
              return ErrorView(
                error: snapshot.error,
                what: context.l.panLoadError,
              );
            }

            final items = snapshot.data ?? [];
            if (items.isEmpty) {
              return Column(
                children: [
                  Expanded(
                    child: EmptyState(
                      image: 'assets/images/vacio_despensa.png',
                      title: context.l.panEmptyTitle,
                      message: context.l.panEmptyHint,
                      actionLabel: context.l.panAddProduct,
                      onAction: _openAddOptions,
                    ),
                  ),
                  // El botiquín no depende de la cocina: se ve aunque esté vacía.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      96,
                    ),
                    child: CabinetZoneRow(homeId: _homeId),
                  ),
                ],
              );
            }

            return Stack(
              children: [
                Positioned.fill(child: _buildKitchen(items)),
                // Indicador discreto de "cambios por sincronizar", encima de la
                // lista para no empujarla al aparecer y desaparecer.
                if (shouldShowPendingIndicator(_pendingCount))
                  Positioned(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    bottom: 16,
                    child: IgnorePointer(
                      child: PendingSyncIndicator(pendingCount: _pendingCount),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  static bool _tracksExpiry(InventoryItem i) =>
      i.itemType == 'comida' && i.category != 'Especias';

  /// Mi cocina: cuadrícula de zonas con ilustraciones propias, buscador global
  /// en casa, bloque prioritario "Para gastar ya" y debajo solo la zona
  /// elegida.
  Widget _buildKitchen(List<InventoryItem> items) {
    final zones = summarizeZones(items);
    final zone =
        KitchenZone.byFilterKey(_sectionFilter ?? '') ??
        zones.firstWhere((z) => z.count > 0, orElse: () => zones.first).zone;
    final query = _searchQuery.trim();
    final searching = query.isNotEmpty;
    final shown = items.where(zone.matches).toList();
    final alphabetical =
        zone == KitchenZone.especias ||
        zone == KitchenZone.limpieza ||
        zone == KitchenZone.hogar;
    if (alphabetical) {
      shown.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    } else {
      // Lo que antes caduca, arriba; lo que no tiene fecha, al final.
      shown.sort((a, b) {
        final da = a.daysUntilExpiry, db = b.daysUntilExpiry;
        if (da == null && db == null) {
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        }
        if (da == null) return 1;
        if (db == null) return -1;
        return da.compareTo(db);
      });
    }

    // Los tápers de un mismo plato (uno por día del plan) van en una sola
    // fila: la del que antes caduca, con el total de comidas.
    final sameDish = <String, List<InventoryItem>>{};
    shown.removeWhere((i) {
      if (i.kind != 'dish' || i.recipeId == null) return false;
      final list = sameDish.putIfAbsent(
        '${i.recipeId}|${i.category}',
        () => [],
      );
      list.add(i);
      return list.length > 1;
    });
    _sameDish = {
      for (final list in sameDish.values)
        if (list.length > 1) list.first.id: list,
    };

    final normQuery = CategoryIcons.normalize(query);
    final matches = !searching
        ? const <InventoryItem>[]
        : [
            for (final i in items)
              if (CategoryIcons.normalize(i.name).contains(normQuery)) i,
          ];
    final urgent = searching
        ? const <InventoryItem>[]
        : urgentPantryItems(items, packSizeOf: _packOf);

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        112,
      ),
      children: [
        KitchenZonesGrid(
          zones: zones,
          selected: searching ? null : zone,
          onSelect: (z) {
            HapticFeedback.selectionClick();
            setState(() {
              _searchCtrl.clear();
              _searchQuery = '';
              _sectionFilter = z.filterKey;
            });
          },
          onAdd: widget.embedded ? _openAddOptions : null,
          trailing: _cleanupMenu(items, zone),
        ),
        CabinetZoneRow(homeId: _homeId),
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: _searchCtrl,
          onChanged: (v) => setState(() => _searchQuery = v),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: context.l.panSearchHint,
            prefixIcon: Icon(Icons.search_rounded, color: AppColors.woodDark),
            suffixIcon: _searchQuery.isEmpty
                ? null
                : IconButton(
                    tooltip: context.l.clear,
                    icon: Icon(Icons.close_rounded, color: AppColors.woodDark),
                    onPressed: () {
                      _searchCtrl.clear();
                      setState(() => _searchQuery = '');
                    },
                  ),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            enabledBorder: SoftInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: BorderSide(color: AppColors.cardEdge),
            ),
            focusedBorder: SoftInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: BorderSide(color: AppColors.woodDark, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (searching) ...[
          if (matches.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  const MiauCharacter(
                    mood: MiauMood.curious,
                    size: 76,
                    interactive: true,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    context.l.panSearchEmpty,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMuted,
                  ),
                ],
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(1.5),
              decoration: AppTheme.surfaceDecoration(radius: AppRadius.md),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md - 1.5),
                child: Column(
                  children: [
                    for (var k = 0; k < matches.length; k++) ...[
                      if (k > 0)
                        Divider(height: 1, indent: 76, color: AppColors.line),
                      _itemRow(matches[k], showZone: true),
                    ],
                  ],
                ),
              ),
            ),
        ] else ...[
          if (urgent.isNotEmpty) ...[
            _urgentCard(urgent),
            const SizedBox(height: AppSpacing.lg),
          ] else ...[
            // Al revés que el plan: ideas de recetas con lo que ya hay.
            Material(
              color: AppColors.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                side: BorderSide(color: AppColors.cardEdge),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        const DiscoverRecipesScreen(pantryMode: true),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: AppColors.terracottaBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.soup_kitchen_outlined,
                          size: 18,
                          color: AppColors.terracottaText,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          context.l.panWhatToCook,
                          style: AppTextStyles.titleSmall,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.inkMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          AnimatedSwitcher(
            duration: AppMotion.effectiveDuration(
              AppMotion.normal,
              reduceMotion: AppMotion.reduceMotionOf(context),
            ),
            switchInCurve: AppMotion.easeOut,
            switchOutCurve: AppMotion.easeOut,
            child: Column(
              key: ValueKey(zone.filterKey),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 4,
                    bottom: AppSpacing.sm,
                  ),
                  child: Text(
                    '${context.l.kitchenZone(zone.name)} · ${shown.length}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ),
                if (shown.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Column(
                      children: [
                        const MiauCharacter(
                          mood: MiauMood.curious,
                          size: 64,
                          interactive: true,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          context.l.panNothingHere,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.inkMuted),
                        ),
                      ],
                    ),
                  )
                else
                  for (final (gi, g) in _groups(
                    shown,
                    byShelf: !alphabetical,
                  ).indexed) ...[
                    if (g.label != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(4, 4, 0, 6),
                        child: Text(
                          g.label!,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: g.color ?? AppColors.inkMuted,
                          ),
                        ),
                      ),
                    // Al cambiar de zona, los productos entran con un fundido suave.
                    StaggeredEntrance(
                      key: ValueKey('${zone.filterKey}-$gi'),
                      index: gi,
                      slideFrom: 8,
                      child: Container(
                        // El relleno deja el borde por encima de las filas opacas.
                        padding: const EdgeInsets.all(1.5),
                        decoration: AppTheme.surfaceDecoration(
                          radius: AppRadius.md,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppRadius.md - 1.5,
                          ),
                          child: Column(
                            children: [
                              for (var k = 0; k < g.items.length; k++) ...[
                                if (k > 0)
                                  Divider(
                                    height: 1,
                                    indent: 76,
                                    color: AppColors.line,
                                  ),
                                _itemRow(g.items[k], showZone: false),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  /// Bloque prioritario "Para gastar ya": caducados, próximos a caducar, tápers
  /// en nevera y envases abiertos, más acceso directo a ideas de cocina.
  Widget _urgentCard(List<InventoryItem> urgent) {
    String badgeFor(InventoryItem item) {
      final days = item.daysUntilExpiry;
      if (days != null && days < 0) return context.l.stExpired;
      if (days == 0) return context.l.panExpiresToday;
      if (days == 1) return context.l.panExpiresTomorrow;
      if (days != null && days <= 3) return context.l.panExpiresIn(days);
      if (item.kind == 'dish') return item.kindLabel;
      return context.l.panOpenedBadge;
    }

    Color badgeColor(InventoryItem item) {
      return switch (item.expiryStatus) {
        ExpiryStatus.caducado => AppColors.expired,
        ExpiryStatus.pronto => AppColors.soon,
        _ => item.kind == 'dish' ? AppColors.sage : AppColors.terracottaText,
      };
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.goldBg, AppColors.card],
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.soon.withValues(alpha: 0.3)),
        boxShadow: AppElevation.level1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_fire_department_rounded,
                size: 18,
                color: AppColors.terracottaText,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.l.panUseSoonTitle.toUpperCase(),
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.terracottaText,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: AppRadius.pillRadius,
                ),
                child: Text(
                  '${urgent.length}',
                  style: AppTextStyles.numeric(AppTextStyles.label),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final item in _urgentAll ? urgent : urgent.take(4))
            InkWell(
              onTap: () => _openItemActions(item),
              borderRadius: AppRadius.smRadius,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: badgeColor(item),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        shoppingCleanName(item.name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleSmall,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      pantryQtyLabel(
                        item.quantity,
                        item.unit,
                        packSize: _packOf(item),
                        byLevel: isLevelTracked(item),
                      ),
                      style: AppTextStyles.labelMuted,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: AppRadius.pillRadius,
                      ),
                      child: Text(
                        badgeFor(item),
                        style: AppTextStyles.label.copyWith(
                          fontSize: 11,
                          color: badgeColor(item),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (urgent.length > 4)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => setState(() => _urgentAll = !_urgentAll),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                ),
                child: Text(
                  _urgentAll
                      ? context.l.recLess
                      : '${context.l.recMore} (${urgent.length - 4})',
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          FilledButton.tonalIcon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const DiscoverRecipesScreen(pantryMode: true),
              ),
            ),
            icon: const Icon(Icons.soup_kitchen_outlined, size: 18),
            label: Text(context.l.panWhatToCook),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(42),
              backgroundColor: AppColors.card,
              foregroundColor: AppColors.ink,
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  /// Parte la zona en estantes (preparados, verdura y fruta, carne y
  /// pescado, bebidas…) para encontrar las cosas de un vistazo. Dentro de
  /// cada estante sigue el orden por caducidad. Con un solo estante no se
  /// pone título.
  List<({String? label, Color? color, List<InventoryItem> items})> _groups(
    List<InventoryItem> items, {
    required bool byShelf,
  }) {
    if (!byShelf) return [(label: null, color: null, items: items)];
    final buckets = <PantryShelf, List<InventoryItem>>{};
    for (final i in items) {
      buckets.putIfAbsent(shelfOf(i), () => []).add(i);
    }
    final groups = [
      for (final k in PantryShelf.values)
        if (buckets[k] case final list?)
          (
            label: context.l.pantryShelf(k.name),
            color: null as Color?,
            items: list,
          ),
    ];
    return groups.length == 1
        ? [(label: null, color: null, items: items)]
        : groups;
  }

  /// Tápers del mismo plato juntados en una fila (id de la fila -> todos).
  Map<String, List<InventoryItem>> _sameDish = const {};

  /// Fila de producto: foto, nombre, cantidad y, si caduca, cuándo.
  Widget _itemRow(InventoryItem item, {required bool showZone}) {
    final same = showZone ? null : _sameDish[item.id];
    final total = same?.fold<double>(0, (t, i) => t + i.quantity);
    final days = _tracksExpiry(item) ? item.daysUntilExpiry : null;
    final (String, Color)? expiry = switch (days) {
      null => null,
      // Corto, para que quepa en una línea junto al − / +.
      < -1 => (context.l.stExpired, AppColors.expired),
      -1 => (context.l.panExpiredYesterday, AppColors.expired),
      0 => (context.l.panExpiresToday, AppColors.expired),
      1 => (context.l.panExpiresTomorrow, AppColors.soon),
      <= 3 => (context.l.panExpiresIn(days), AppColors.soon),
      // Lo que dura meses no necesita aviso en la fila (está en la ficha).
      > 60 => null,
      _ => (context.l.panExpiresIn(days), AppColors.fresh),
    };
    final zoneLabel = showZone
        ? context.l.kitchenZone(
            KitchenZone.values.firstWhere((z) => z.matches(item)).name,
          )
        : null;
    // Semáforo por nivel solo en especias/limpieza/hogar en unidades; el resto
    // muestra siempre sus gramos, ml o unidades exactas.
    final byLevel = isLevelTracked(item);
    final pack = _packOf(item);
    final opened = isPantryItemOpened(item, pack);
    final packLabel = (pack != null && isMeasureUnit(item.unit))
        ? context.l.panPackLabel(shoppingQtyLabel(pack, item.unit))
        : null;
    final subtitle = [
      ?zoneLabel,
      ?packLabel,
      if (item.isStaple) context.l.panNotBought,
    ].where((t) => t.isNotEmpty).join(' · ');

    // Fondo opaco: al deslizar, el color de la acción no se ve a través.
    final row = Material(
      color: AppColors.card,
      child: InkWell(
        onTap: () => _openItemActions(item),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            children: [
              // Tocar la foto permite cambiarla, como en la compra.
              Semantics(
                button: true,
                label: context.l.changePhoto,
                child: GestureDetector(
                  onTap: () => _changePhoto(item),
                  child: FoodImage(
                    name: item.name,
                    itemType: item.itemType,
                    imageUrl: item.imageUrl,
                    size: 52,
                    radius: 14,
                    photoOnly: true,
                    // Sin foto real: la ilustración cozy de categoría (último
                    // recurso) en vez de un recuadro en blanco. La foto del
                    // catálogo siempre tiene prioridad (FEAT-003/004).
                    illustrationFallback: true,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shoppingCleanName(
                        // Juntos no tiene sentido el día de cada táper.
                        same == null
                            ? item.name
                            : item.name.replaceFirst(
                                RegExp(r' \([^)]*\)$'),
                                '',
                              ),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                    // Caducidad y estado "Abierto" bajo el nombre, en una línea.
                    if (expiry != null || opened) ...[
                      const SizedBox(height: 3),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (opened)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 1.5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.soonBg,
                                borderRadius: AppRadius.pillRadius,
                              ),
                              child: Text(
                                context.l.panOpenedBadge,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.soon,
                                ),
                              ),
                            ),
                          if (expiry != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: expiry.$2,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Flexible(
                                  child: Text(
                                    expiry.$1,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: expiry.$2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                    if (item.kind == 'dish' &&
                        item.category == 'Congelador') ...[
                      const SizedBox(height: 6),
                      InkWell(
                        onTap: () => _moveToZone(item, KitchenZone.nevera),
                        borderRadius: AppRadius.pillRadius,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.frostBg,
                            borderRadius: AppRadius.pillRadius,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.kitchen_rounded,
                                size: 14,
                                color: AppColors.frost,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                context.l.panThawToFridge,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.frost,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              QuantityStepper(
                label: pantryQtyLabel(
                  total ?? item.quantity,
                  item.unit,
                  packSize: pack,
                  byLevel: byLevel,
                ),
                onMinus: () => _step(item, up: false, pack: pack),
                onPlus: () => _step(item, up: true, pack: pack),
              ),
            ],
          ),
        ),
      ),
    );
    // Derecha: consumido hoy. Izquierda: a la lista de la compra.
    return SwipeAction(
      key: ValueKey(item.id),
      radius: 0,
      toRight: item.itemType == 'comida'
          ? SwipeSide(
              icon: Icons.check_rounded,
              color: AppColors.done,
              label: context.l.panConsumed,
              onTrigger: () => _consume(item),
            )
          : null,
      toLeft: SwipeSide(
        icon: Icons.add_shopping_cart_rounded,
        color: AppColors.terracotta,
        label: context.l.panToShopping,
        onTrigger: () => _addToShopping(item),
      ),
      child: row,
    );
  }

  /// Lo que trae cada envase según el hogar, en la unidad de la fila.
  static double? _packOf(InventoryItem i) {
    final own = CountPrefs.customPackOf(i.name);
    if (own == null) return null;
    return packSizeIn((quantity: own.size, unit: own.unit), i.unit);
  }

  /// − / + de la fila. Bajar del mínimo lo da por consumido hoy (con
  /// deshacer); llegar a "Se acaba" lo apunta en la compra.
  Future<void> _step(
    InventoryItem item, {
    required bool up,
    double? pack,
  }) async {
    final byLevel = isLevelTracked(item);
    final next = pantryQtyNext(
      item.quantity,
      item.unit,
      up: up,
      packSize: pack,
      byLevel: byLevel,
    );
    if (next == null) return _consume(item);
    await _setQuantity(item, next);
    if (byLevel &&
        !up &&
        !isMeasureUnit(item.unit) &&
        next <= pantryLevelLow &&
        item.quantity > pantryLevelLow) {
      await _addToShopping(item);
    }
  }

  Future<void> _setQuantity(InventoryItem item, double quantity) async {
    HapticFeedback.selectionClick();
    try {
      // Escritura optimista: la fila repinta AL INSTANTE desde el stream de
      // _repo.changes (no hace falta _reload por cada toque). El refresco con el
      // servidor se agrupa con el debouncer para que el +/- no vaya a tirones.
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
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

  Future<void> _addToShopping(InventoryItem item) async {
    try {
      await _restockDepletedStaple(item, previousQty: item.quantity);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            friendlyError(e, context.l.panCouldNotAddToShop(item.name)),
          ),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Menú de limpieza: quitar lo caducado (de toda la cocina), vaciar la zona
  /// que se ve o vaciarlo todo. Vaciar pide confirmación.
  Widget _cleanupMenu(List<InventoryItem> all, KitchenZone? zone) {
    final expired = all
        .where(
          (i) => _tracksExpiry(i) && i.expiryStatus == ExpiryStatus.caducado,
        )
        .toList();
    final inZone = zone == null
        ? <InventoryItem>[]
        : all.where(zone.matches).toList();
    return PopupMenuButton<String>(
      tooltip: context.l.moreOptions,
      icon: Icon(Icons.more_horiz_rounded, color: AppColors.ink),
      color: AppColors.card,
      onSelected: (v) => switch (v) {
        'expired' => _deleteMany(
          expired,
          done: context.l.panExpiredDeleted(expired.length),
        ),
        'history' => _openHistory(),
        'zone' => _confirmEmpty(inZone, context.l.kitchenZone(zone!.name)),
        _ => _confirmEmpty(all, context.l.panMyKitchen),
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'history', child: Text(context.l.panUsedHistory)),
        PopupMenuItem(
          value: 'expired',
          enabled: expired.isNotEmpty,
          child: Text(
            expired.isEmpty
                ? context.l.panNothingExpired
                : context.l.panDeleteExpired(expired.length),
          ),
        ),
        if (inZone.isNotEmpty)
          PopupMenuItem(
            value: 'zone',
            child: Text(
              context.l.panEmptyZone(context.l.kitchenZone(zone!.name)),
              style: TextStyle(color: AppColors.expired),
            ),
          ),
        PopupMenuItem(
          value: 'all',
          child: Text(
            context.l.panEmptyZone(context.l.panMyKitchen),
            style: TextStyle(color: AppColors.expired),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmEmpty(List<InventoryItem> items, String where) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l.panEmptyAsk(where)),
        content: Text(context.l.panWillDelete(items.length)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.expired,
              foregroundColor: AppColors.onTerracotta,
            ),
            child: Text(context.l.panEmpty),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      await _deleteMany(items, done: context.l.panDeleted(items.length));
    }
  }

  /// Borra [items] de forma optimista y ofrece deshacer (los vuelve a crear).
  Future<void> _deleteMany(
    List<InventoryItem> items, {
    required String done,
  }) async {
    if (items.isEmpty) return;
    HapticFeedback.mediumImpact();
    try {
      for (final item in items) {
        await _repo.applyLocalWrite(
          buildDeleteOp(
            table: kInventoryTable,
            id: item.id,
            nowMillis: DateTime.now().millisecondsSinceEpoch,
            seq: _nextSeq(),
          ),
        );
      }
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(done),
          // Con acción Flutter la deja fija; que se vaya sola.
          persist: false,
          action: SnackBarAction(
            label: context.l.undo,
            onPressed: () async {
              for (final item in items) {
                await _applyUpsert(item, editing: false);
              }
            },
          ),
        ),
      );
    } catch (e) {
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotDelete)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Menú de acciones de un producto (pulsación larga o toque): editar,
  /// mover de zona, foto, marcar/quitar "no comprar" y eliminar.
  Future<void> _openItemActions(InventoryItem item) async {
    final zone = KitchenZone.values.firstWhere((z) => z.matches(item));
    final qty = pantryQtyLabel(
      item.quantity,
      item.unit,
      packSize: _packOf(item),
      byLevel: isLevelTracked(item),
    );
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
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
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.cardEdge),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: FoodImage(
                      name: item.name,
                      itemType: item.itemType,
                      imageUrl: isStockPhoto(item.imageUrl)
                          ? null
                          : item.imageUrl,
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
                        Text(
                          shoppingCleanName(item.name),
                          style: AppTextStyles.title,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          [
                            ctx.l.kitchenZone(zone.name),
                            if (qty.isNotEmpty) qty,
                          ].join(' · '),
                          style: AppTextStyles.labelMuted,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Container(
                decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.edit_outlined,
                        color: AppColors.terracottaText,
                      ),
                      title: Text(context.l.edit),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.inkMuted,
                      ),
                      onTap: () => Navigator.of(ctx).pop('edit'),
                    ),
                    Divider(
                      height: 1,
                      indent: 56,
                      endIndent: 16,
                      color: AppColors.line,
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.image_outlined,
                        color: AppColors.terracottaText,
                      ),
                      title: Text(context.l.changePhoto),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.inkMuted,
                      ),
                      onTap: () => Navigator.of(ctx).pop('photo'),
                    ),
                    Divider(
                      height: 1,
                      indent: 56,
                      endIndent: 16,
                      color: AppColors.line,
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.swap_horiz_rounded,
                        color: AppColors.inkMuted,
                      ),
                      title: Text(context.l.panMoveZone),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.inkMuted,
                      ),
                      onTap: () => Navigator.of(ctx).pop('move'),
                    ),
                    if (item.itemType == 'comida') ...[
                      Divider(
                        height: 1,
                        indent: 56,
                        endIndent: 16,
                        color: AppColors.line,
                      ),
                      ListTile(
                        leading: Icon(
                          item.isStaple
                              ? Icons.add_shopping_cart
                              : Icons.remove_shopping_cart,
                          color: AppColors.inkMuted,
                        ),
                        title: Text(
                          item.isStaple
                              ? context.l.panShopAgain
                              : context.l.panDontShop,
                        ),
                        subtitle: item.isStaple
                            ? null
                            : Text(context.l.panStapleHint),
                        onTap: () => Navigator.of(ctx).pop('staple'),
                      ),
                      Divider(
                        height: 1,
                        indent: 56,
                        endIndent: 16,
                        color: AppColors.line,
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.check_circle_outline_rounded,
                          color: AppColors.done,
                        ),
                        title: Text(context.l.panConsumed),
                        subtitle: item.isStaple
                            ? Text(context.l.panWillAddToShop)
                            : null,
                        onTap: () => Navigator.of(ctx).pop('consumed'),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(ctx).pop('delete'),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.expired,
                ),
                label: Text(context.l.delete),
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
      ),
    );
    if (!mounted || action == null) return;
    if (action == 'edit') {
      final changed = await Navigator.of(context).push<InventoryItem>(
        MaterialPageRoute(builder: (_) => AddInventoryItemScreen(item: item)),
      );
      if (changed != null) await _applyUpsert(changed, editing: true);
    } else if (action == 'move') {
      final target = await _pickZone(item);
      if (target != null) await _moveToZone(item, target);
    } else if (action == 'staple') {
      await _toggleStaple(item, !item.isStaple);
    } else if (action == 'consumed') {
      final picked = await _askConsumed(item);
      if (picked != null) {
        await _consume(item, on: picked.on, amount: picked.amount);
      }
    } else if (action == 'photo') {
      await _changePhoto(item);
    } else if (action == 'delete') {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(context.l.panDeleteAsk(shoppingCleanName(item.name))),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(context.l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.expired,
                foregroundColor: AppColors.onTerracotta,
              ),
              child: Text(context.l.delete),
            ),
          ],
        ),
      );
      if (ok == true) {
        HapticFeedback.mediumImpact();
        await _deleteItem(item);
      }
    }
  }

  Future<KitchenZone?> _pickZone(InventoryItem item) {
    final current = KitchenZone.values.firstWhere((z) => z.matches(item));
    return showModalBottomSheet<KitchenZone>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(context.l.panMoveZone, style: AppTextStyles.title),
              ),
              for (final z in KitchenZone.values)
                ListTile(
                  leading: Image.asset(
                    z.assetPath,
                    width: 28,
                    height: 28,
                    fit: BoxFit.contain,
                    cacheWidth: 84,
                  ),
                  title: Text(context.l.kitchenZone(z.name)),
                  trailing: z == current
                      ? Icon(Icons.check_rounded, color: AppColors.done)
                      : null,
                  enabled: z != current,
                  onTap: () => Navigator.of(ctx).pop(z),
                ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _moveToZone(InventoryItem item, KitchenZone target) async {
    HapticFeedback.selectionClick();
    final isHome =
        target == KitchenZone.limpieza || target == KitchenZone.hogar;
    final now = DateTime.now();
    final tomorrow = DateTime(
      now.year,
      now.month,
      now.day + 1,
    ).toIso8601String().split('T').first;
    final changes = <String, dynamic>{
      'category': target.filterKey,
      'item_type': isHome ? 'hogar' : 'comida',
      if (item.kind == 'dish' && target == KitchenZone.nevera)
        'best_before': tomorrow,
      // Un producto cambia de fecha con el sitio (al congelador, fuera…).
      if (!isHome && item.itemType == 'comida')
        ...zoneMoveDates(item, target.filterKey, today: now),
    };
    // La próxima vez la app ya lo pone ahí (no en tápers ni platos).
    if (item.kind == 'ingredient') {
      final homeId = item.homeId.isNotEmpty ? item.homeId : await _homeId();
      unawaited(
        ShelfLifeMemory(
          Supabase.instance.client,
        ).rememberZone(homeId: homeId, name: item.name, zone: target.filterKey),
      );
    }
    try {
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: changes,
          nowMillis: now.millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.l.panMovedTo(context.l.kitchenZone(target.name)),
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
    }
  }

  /// Saca [amount] (todo, si es null) de la despensa como consumido el día
  /// [on] (hoy, si es null) y lo apunta en el historial. Se puede deshacer.
  Future<void> _consume(
    InventoryItem item, {
    DateTime? on,
    double? amount,
  }) async {
    HapticFeedback.mediumImpact();
    final now = DateTime.now();
    final day = on ?? DateTime(now.year, now.month, now.day);
    final used = (amount ?? item.quantity).clamp(0, item.quantity).toDouble();
    final left = item.quantity - used;
    final name = shoppingCleanName(item.name);
    try {
      if (left <= 0 && item.isStaple) {
        // Básico: queda a 0 y vuelve a la compra (avisa él mismo).
        await _markDepleted(item);
      } else {
        await _repo.applyLocalWrite(
          left <= 0
              ? buildDeleteOp(
                  table: kInventoryTable,
                  id: item.id,
                  nowMillis: now.millisecondsSinceEpoch,
                  seq: _nextSeq(),
                )
              : buildUpdateOp(
                  table: kInventoryTable,
                  id: item.id,
                  changes: {'quantity': left},
                  nowMillis: now.millisecondsSinceEpoch,
                  seq: _nextSeq(),
                ),
        );
        await _reload();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotUpdate)),
          backgroundColor: AppColors.expired,
        ),
      );
      return;
    }
    final logId = await _logConsumed(item, used, day);
    if (!mounted || (left <= 0 && item.isStaple)) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l.panConsumedOn(name, _dayLabel(context, day))),
        persist: false,
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () async {
            if (left <= 0) {
              await _applyUpsert(item, editing: false);
            } else {
              await _setQuantity(item, item.quantity);
            }
            if (logId != null) {
              try {
                await Supabase.instance.client
                    .from('pantry_log')
                    .delete()
                    .eq('id', logId);
              } catch (_) {}
            }
          },
        ),
      ),
    );
  }

  /// Apunta en el historial lo consumido (o tirado, con [reason]). Devuelve su id (null si no hay red).
  // shortcut: el historial necesita conexión (no pasa por la cola offline);
  // meterlo en OfflineProvider si hace falta apuntarlo sin red.
  Future<String?> _logConsumed(
    InventoryItem item,
    double used,
    DateTime day, {
    String reason = 'consumido',
  }) async {
    try {
      final homeId = item.homeId.isNotEmpty ? item.homeId : await _homeId();
      final row = await Supabase.instance.client
          .from('pantry_log')
          .insert({
            'home_id': homeId,
            'name': item.name,
            'quantity': used,
            'unit': item.unit,
            'reason': reason,
            // Gastado a punto de caducar: cuenta como aprovechado.
            'rescued':
                reason == 'consumido' &&
                item.expiryStatus == ExpiryStatus.pronto,
            'used_on': day.toIso8601String().split('T').first,
          })
          .select('id')
          .single();
      return row['id'] as String?;
    } catch (e) {
      debugPrint('pantry_log: $e');
      return null;
    }
  }

  static String _dayLabel(BuildContext context, DateTime day) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(day.year, day.month, day.day);
    final diff = today.difference(d).inDays;
    if (diff == 0) return context.l.todayLower;
    if (diff == 1) return context.l.yesterdayLower;
    return context.l.panOnDate(d.day, d.month);
  }

  /// Hoja "Consumido": qué día y, si hay varios, cuántos.
  Future<({DateTime on, double amount})?> _askConsumed(
    InventoryItem item,
  ) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    var day = today;
    var amount = item.quantity;
    final countable =
        shoppingQtyNext(1, item.unit, up: true) == 2 && item.quantity > 1;
    return showModalBottomSheet<({DateTime on, double amount})>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final yesterday = today.subtract(const Duration(days: 1));
          final other = day != today && day != yesterday;
          Widget dayChip(String label, bool selected, VoidCallback onTap) =>
              ChoiceChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) => onTap(),
              );
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shoppingCleanName(item.name),
                    style: AppTextStyles.sheetTitle,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    context.l.panWhen,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      dayChip(context.l.today, day == today, () {
                        setSheet(() => day = today);
                      }),
                      dayChip(context.l.yesterday, day == yesterday, () {
                        setSheet(() => day = yesterday);
                      }),
                      dayChip(
                        other
                            ? '${day.day}/${day.month}'
                            : context.l.panOtherDay,
                        other,
                        () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: day,
                            firstDate: today.subtract(const Duration(days: 60)),
                            lastDate: today,
                            helpText: context.l.panWhichDay,
                          );
                          if (picked != null) setSheet(() => day = picked);
                        },
                      ),
                    ],
                  ),
                  if (countable) ...[
                    const SizedBox(height: 16),
                    Text(
                      context.l.panHowMany,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    QuantityStepper(
                      label: amount == item.quantity
                          ? context.l.panAll(
                              shoppingQtyLabel(amount, item.unit),
                            )
                          : shoppingQtyLabel(amount, item.unit),
                      onMinus: amount <= 1
                          ? null
                          : () => setSheet(() => amount -= 1),
                      onPlus: () => setSheet(
                        () => amount = (amount + 1).clamp(1, item.quantity),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: TactileButton(
                      label: context.l.panConsumed,
                      icon: Icons.check_rounded,
                      onPressed: () =>
                          Navigator.of(ctx).pop((on: day, amount: amount)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Cambia la foto del producto (súper, cámara o galería).
  Future<void> _changePhoto(InventoryItem item) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                shoppingCleanName(item.name),
                style: AppTextStyles.title,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                decoration: AppTheme.surfaceDecoration(radius: AppRadius.md),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: productPhotoTiles(
                    ctx,
                    name: item.name,
                    imageUrl: item.imageUrl,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
    if (action == null || !mounted) return;
    try {
      final homeId = item.homeId.isNotEmpty ? item.homeId : await _homeId();
      final keys = await HomeSupermarkets(Supabase.instance.client).load();
      if (!mounted) return;
      final url = await pickProductPhoto(
        context,
        action,
        homeId: homeId,
        name: item.name,
        imageUrl: item.imageUrl,
        supermarketKey: keys.keys.isEmpty ? null : keys.keys.first,
      );
      if (url == null) return;
      await _repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: {'image_url': url},
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: _nextSeq(),
        ),
      );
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

  /// Lo que ha salido de la despensa estas semanas y qué día.
  Future<void> _openHistory() async {
    final rows = Supabase.instance.client
        .from('pantry_log')
        .select('name, quantity, unit, reason, used_on')
        .order('used_on', ascending: false)
        .order('created_at', ascending: false)
        .limit(60);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        builder: (ctx, scroll) => FutureBuilder<List<Map<String, dynamic>>>(
          future: rows,
          builder: (ctx, snap) {
            if (!snap.hasData) {
              return snap.hasError
                  ? ErrorView(error: snap.error, what: context.l.couldNotLoad)
                  : const ListSkeleton(rows: 5);
            }
            final list = snap.data!;
            return ListView(
              controller: scroll,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                Text(
                  context.l.panUsedHistory,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 12),
                if (list.isEmpty)
                  Text(
                    context.l.panNothingYet,
                    style: TextStyle(color: AppColors.inkMuted),
                  ),
                for (final r in list)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: FoodImage(
                      name: (r['name'] ?? '').toString(),
                      size: 40,
                      radius: 10,
                    ),
                    title: Text(
                      shoppingCleanName((r['name'] ?? '').toString()),
                    ),
                    subtitle: Text(
                      [
                        inventoryQtyLabel(
                          (r['quantity'] as num?)?.toDouble(),
                          r['unit'] as String?,
                        ),
                        switch (r['reason']) {
                          'receta' => context.l.panWhenCooking,
                          'tirado' => context.l.panReviewThrown,
                          _ => context.l.panConsumed,
                        },
                      ].where((t) => t.isNotEmpty).join(' · '),
                    ),
                    trailing: Text(
                      _dayLabel(ctx, DateTime.parse(r['used_on'] as String)),
                      style: TextStyle(color: AppColors.inkMuted),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
