import 'dart:async';
import 'dart:convert';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'services/local_stores.dart';
import 'services/ready_learning.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'utils/money.dart';

import 'models/shopping_list_item.dart';
import 'models/supermarket.dart';
import 'services/count_prefs.dart';
import 'services/home_country.dart';
import 'services/offline_provider.dart';
import 'services/price_memory.dart';
import 'services/product_photo_resolver.dart';
import 'services/product_search_service.dart';
import 'services/shopping_checkout.dart';
import 'theme/app_theme.dart';
import 'widgets/animations/celebrate.dart';
import 'utils/friendly_error.dart';
import 'utils/shopping_display.dart';
import 'utils/ticket_date.dart';
import 'utils/ticket_pack.dart';
import 'utils/ticket_reconcile.dart';
import 'widgets/food_category_icon.dart';
import 'widgets/miau_character.dart';
import 'l10n/l10n.dart';
import 'widgets/cat_glow.dart';
import 'theme/soft_input_border.dart';

/// Escanea un ticket con la cámara/galería, lo procesa con IA y muestra una
/// pantalla de revisión editable antes de guardar. Aprende las correcciones.
/// Con [ticketId] edita un ticket ya guardado (fecha, tienda, productos).
class ScanTicketScreen extends StatefulWidget {
  const ScanTicketScreen({super.key, this.ticketId, this.shoppingListId});

  final String? ticketId;

  /// Lista de la compra desde la que se abre el escáner (null = principal).
  final String? shoppingListId;

  @override
  State<ScanTicketScreen> createState() => _ScanTicketScreenState();
}

class _ScanTicketScreenState extends State<ScanTicketScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  final _picker = ImagePicker();

  bool _processing = false;
  bool _saving = false;

  // Datos extraídos (editables)
  final _merchantController = TextEditingController();
  DateTime _purchasedAt = DateTime.now();
  List<_ItemRow> _items = [];
  bool _hasResult = false;
  bool _addToPantry = true;
  bool _pantryToggledByUser = false;
  TicketReconcileResult? _reconcile;

  /// Lo de la lista que trae este ticket, para enseñarlo antes de guardar.
  List<({ShoppingListItem item, double? left})> _fromList = const [];

  /// Filas de [_fromList] que la persona prefiere no tachar.
  final Set<String> _keepOnList = {};
  Future<void>? _reconcileFuture;
  bool _autoSkippedPantry = false;

  @override
  void initState() {
    super.initState();
    if (widget.ticketId != null) _loadTicket(widget.ticketId!);
  }

  /// Carga un ticket guardado en la pantalla de revisión.
  Future<void> _loadTicket(String id) async {
    setState(() => _processing = true);
    try {
      final t = await _client
          .from('tickets')
          .select(
            'merchant, purchased_at, created_at, '
            'ticket_items(raw_name, name, category, quantity, total_price, '
            'pack_size, position)',
          )
          .eq('id', id)
          .single();
      final items = [...(t['ticket_items'] as List? ?? const [])]
        ..sort(
          (a, b) => ((a['position'] as num?) ?? 0).compareTo(
            (b['position'] as num?) ?? 0,
          ),
        );
      String s(dynamic v) => v == null ? '' : v.toString();
      String n(dynamic v) {
        final d = (v as num?)?.toDouble();
        if (d == null) return '';
        return d == d.roundToDouble() ? d.toStringAsFixed(0) : d.toString();
      }

      if (!mounted) return;
      setState(() {
        _merchantController.text = s(t['merchant']);
        _purchasedAt = ticketDate(t) ?? DateTime.now();
        _items = [
          for (final m in items)
            _ItemRow(
              rawName: s(m['raw_name']),
              name: s(m['name']),
              category: s(m['category']),
              quantity: n(m['quantity']),
              totalPrice: n(m['total_price']),
              pack: s(m['pack_size']),
            ),
        ];
        _hasResult = true;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.stkOpenError))),
      );
      Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  /// Guarda los cambios de un ticket ya guardado: datos del ticket y sus
  /// productos (se reemplazan). No toca la despensa ni la lista.
  Future<void> _saveEdit(String id) async {
    setState(() => _saving = true);
    try {
      final t = await _client
          .from('tickets')
          .update({
            'merchant': _merchantController.text.trim(),
            'total_amount': _total,
            'purchased_at': _purchasedAt.toIso8601String().split('T').first,
          })
          .eq('id', id)
          .select('home_id')
          .single();
      // Primero los nuevos y luego se quitan los viejos: si algo falla a
      // medias no se pierden los productos.
      final old = await _client
          .from('ticket_items')
          .select('id')
          .eq('ticket_id', id);
      final rows = _itemRows(id, t['home_id']);
      if (rows.isNotEmpty) await _client.from('ticket_items').insert(rows);
      final oldIds = [for (final r in old) r['id']];
      if (oldIds.isNotEmpty) {
        await _client.from('ticket_items').delete().inFilter('id', oldIds);
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.nutSaveError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  List<Map<String, dynamic>> _itemRows(String ticketId, dynamic homeId) {
    final rows = <Map<String, dynamic>>[];
    var pos = 0;
    for (final it in _items) {
      final name = it.name.text.trim();
      if (name.isEmpty) continue;
      final qty = _num(it.quantity.text);
      final total = _num(it.totalPrice.text);
      rows.add({
        'ticket_id': ticketId,
        'home_id': homeId,
        'raw_name': it.rawName,
        'name': name,
        'category': it.category.label,
        'quantity': qty,
        if (qty > 0 && total > 0) 'unit_price': total / qty,
        'total_price': total,
        'pack_size': _packOf(it),
        'position': pos++,
      });
    }
    return rows;
  }

  @override
  void dispose() {
    _merchantController.dispose();
    for (final it in _items) {
      it.dispose();
    }
    super.dispose();
  }

  Future<void> _pickAndScan(ImageSource source) async {
    final l = context.l;
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 80,
      );
      if (file == null) return;

      setState(() => _processing = true);
      final bytes = await file.readAsBytes();
      final base64Image = base64Encode(bytes);
      final mime = file.mimeType ?? 'image/jpeg';

      // El servidor corta a los ~50 s; aquí un poco más por la subida. Sin
      // tope, si la red se quedaba colgada la pantalla seguía "leyendo".
      final res = await _client.functions
          .invoke(
            'scan-ticket',
            body: {
              'image_base64': base64Image,
              'mime_type': mime,
              // Nombres en el idioma de la app aunque el ticket venga en
              // catalán ("GALTES" → "Carrilleras").
              ...HomeCountry.aiLocale,
            },
          )
          .timeout(
            const Duration(seconds: 75),
            onTimeout: () => throw l.stkSlow,
          );

      final data = res.data;
      if (data is Map && data['ticket'] is Map) {
        _applyResult(Map<String, dynamic>.from(data['ticket'] as Map));
      } else {
        final msg = (data is Map && data['error'] != null)
            ? data['error'].toString()
            : l.stkReadError;
        throw msg;
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.stkScanError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  void _applyResult(Map<String, dynamic> t) {
    String s(dynamic v) => v == null ? '' : v.toString();
    for (final it in _items) {
      it.dispose();
    }
    final items = <_ItemRow>[];
    final rawItems = t['items'];
    if (rawItems is List) {
      for (final raw in rawItems) {
        final m = raw is Map ? raw : {};
        final rawName = s(m['raw_name']);
        final name = s(m['name']);
        final category = s(m['category']);
        final qtyStr = s(m['quantity']);
        final totalStr = s(m['total_price']);
        var pack =
            ticketPackLabel(s(m['pack_size'])) ??
            guessTicketPack(rawName, name) ??
            '';
        var fromUnitPrice = false;
        final qtyVal = _num(qtyStr);
        final unitVal = _num(m['unit_price'] == null ? '' : s(m['unit_price']));
        final totalVal = _num(totalStr);
        if (pack.isEmpty && qtyVal > 0 && qtyVal != qtyVal.roundToDouble()) {
          pack = ticketPackLabel('${(qtyVal * 1000).round()} g') ?? '';
          fromUnitPrice = pack.isNotEmpty;
        } else if (pack.isEmpty &&
            isSoldByWeight(name, category) &&
            (qtyVal == 0 || qtyVal == 1) &&
            unitVal > 0 &&
            totalVal > 0 &&
            (unitVal - totalVal).abs() > 0.05) {
          final kg = totalVal / unitVal;
          if (kg >= 0.04 && kg <= 15.0) {
            pack = ticketPackLabel('${(kg * 1000).round()} g') ?? '';
            fromUnitPrice = pack.isNotEmpty;
          }
        }
        items.add(
          _ItemRow(
            rawName: rawName,
            name: name,
            category: category,
            quantity: qtyStr,
            totalPrice: totalStr,
            unitsPerPack: ticketUnitsPerPack(m['units_per_pack']),
            pack: pack,
            packFromUnitPrice: fromUnitPrice,
          ),
        );
      }
    }
    setState(() {
      _merchantController.text = s(t['merchant']);
      final dateStr = s(t['purchased_at']);
      final parsed = DateTime.tryParse(dateStr);
      if (parsed != null) _purchasedAt = plausibleTicketDate(parsed);
      _items = items;
      _hasResult = true;
      _reconcile = null;
      _autoSkippedPantry = false;
      _addToPantry = true;
      _pantryToggledByUser = false;
    });
    _reconcileFuture = _reconcileLoadedItems();
    unawaited(_reconcileFuture);
    unawaited(_enrichTicketPacks());
  }

  /// Rellena tamaños desde `product_aliases` y deduce peso/tamaño desde el
  /// `€/kg` o `€/L` del catálogo de la tienda cuando el ticket no lo indica.
  Future<void> _enrichTicketPacks() async {
    try {
      final raws = {
        for (final it in _items)
          if (it.rawName.trim().isNotEmpty &&
              it.pack.text.trim().isEmpty &&
              !isSoldByWeight(it.name.text, it.category.label))
            it.rawName.trim(),
      };
      if (raws.isNotEmpty) {
        final rows = await _client
            .from('product_aliases')
            .select('raw_name, pack_size')
            .inFilter('raw_name', raws.toList())
            .not('pack_size', 'is', null);
        final byRaw = {
          for (final r in rows as List) '${r['raw_name']}': '${r['pack_size']}',
        };
        if (byRaw.isNotEmpty && mounted) {
          setState(() {
            for (final it in _items) {
              if (it.pack.text.trim().isNotEmpty) continue;
              if (isSoldByWeight(it.name.text, it.category.label)) continue;
              final size = byRaw[it.rawName.trim()];
              if (size != null) it.pack.text = size;
            }
          });
        }
      }
    } catch (_) {
      // Sin memoria sigue con lo que diga el ticket o el catálogo.
    }

    final store = Supermarket.fromMerchant(_merchantController.text);
    final catalogStore = catalogKeyFor(store?.key);
    if (catalogStore == null || !mounted) return;

    final pending = <_ItemRow>[
      for (final it in _items)
        if (it.pack.text.trim().isEmpty &&
            it.name.text.trim().isNotEmpty &&
            _num(it.totalPrice.text) > 0 &&
            (_num(it.quantity.text) <= 0 ||
                _num(it.quantity.text) ==
                    _num(it.quantity.text).roundToDouble()))
          it,
    ];
    if (pending.isEmpty) return;

    final found = <(_ItemRow, CatalogTicketPack)>[];
    for (var i = 0; i < pending.length; i += 5) {
      final batch = pending.skip(i).take(5);
      final batchRes = await Future.wait([
        for (final it in batch)
          () async {
            try {
              final name = it.name.text.trim();
              final qtyRaw = _num(it.quantity.text);
              final qty = qtyRaw > 0 ? qtyRaw : 1.0;
              final total = _num(it.totalPrice.text);
              final products = await searchCatalog(
                name,
                catalogStore,
              ).timeout(const Duration(seconds: 6));
              final match = inferTicketPackFromCatalog(
                name: name,
                quantity: qty,
                totalPrice: total,
                catalog: products,
                variableWeight: isSoldByWeight(name, it.category.label),
              );
              if (match != null) return (it, match);
            } catch (_) {}
            return null;
          }(),
      ]);
      for (final entry in batchRes) {
        if (entry != null) found.add(entry);
      }
    }
    if (found.isEmpty || !mounted) return;
    setState(() {
      for (final (it, match) in found) {
        if (it.pack.text.trim().isNotEmpty) continue;
        it.pack.text = match.packLabel;
        it.packFromUnitPrice = match.fromUnitPrice;
        it.catalogStoreLabel = store?.label;
      }
    });
  }

  /// Tamaño normalizado de la línea ("500 g") o null si está vacío o no se
  /// entiende.
  String? _packOf(_ItemRow it) => ticketPackLabel(it.pack.text);

  Future<void> _reconcileLoadedItems() async {
    try {
      final shoppingRows = await OfflineProvider.instance.shopping.readCached();
      final listItems = [
        for (final r in shoppingRows) ShoppingListItem.fromMap(r),
      ];
      final recent = await RecentCheckoutStore().load();
      final result = reconcileTicket(
        ticketNames: [for (final it in _items) it.name.text.trim()],
        listItems: listItems,
        recentCheckouts: recent,
        now: DateTime.now(),
      );
      final fromList = widget.ticketId != null
          ? const <({ShoppingListItem item, double? left})>[]
          : await ShoppingCheckout(client: _client).coveredByTicket(
              [for (final it in _items) it.name.text.trim()],
              listId: widget.shoppingListId,
              bought: _bought(),
            );
      if (!mounted) return;
      setState(() {
        _fromList = fromList;
        _keepOnList.clear();
        _reconcile = result;
        if (result.likelyAlreadySavedToPantry && !_pantryToggledByUser) {
          _addToPantry = false;
          _autoSkippedPantry = true;
        }
      });
    } catch (_) {
      // Sin caché local sigue el comportamiento estándar.
    }
  }

  /// Lo que trae el ticket por nombre: paquetes (o kilos) y unidades por
  /// paquete, para restar de la lista en compras pequeñas.
  Map<String, ({double qty, int units})> _bought() {
    final bought = <String, ({double qty, int units})>{};
    for (final it in _items) {
      final name = it.name.text.trim();
      final q = _num(it.quantity.text);
      if (name.isEmpty || q <= 0) continue;
      final prev = bought[name];
      bought[name] = (qty: (prev?.qty ?? 0) + q, units: it.unitsPerPack);
    }
    return bought;
  }

  double _num(String v) => double.tryParse(v.trim().replaceAll(',', '.')) ?? 0;

  double get _total =>
      _items.fold(0.0, (a, it) => a + _num(it.totalPrice.text));

  Future<void> _save() async {
    final l = context.l;
    setState(() => _saving = true);
    try {
      final user = _client.auth.currentUser;
      if (user == null) throw 'No autenticado';
      final profile = await _client
          .from('profiles')
          .select('home_id')
          .eq('id', user.id)
          .single();
      final homeId = profile['home_id'];
      if (homeId == null) throw l.planNoHome;

      // 1. Crear el ticket
      final ticket = await _client
          .from('tickets')
          .insert({
            'home_id': homeId,
            'storage_path': '', // (futuro: subir la imagen al bucket)
            'merchant': _merchantController.text.trim(),
            'total_amount': _total,
            'purchased_at': _purchasedAt.toIso8601String().split('T').first,
          })
          .select('id')
          .single();
      final ticketId = ticket['id'] as String;

      // 2. Insertar los items
      final rows = _itemRows(ticketId, homeId);
      if (rows.isNotEmpty) {
        await _client.from('ticket_items').insert(rows);
      }

      // 2b. Aprender PRECIOS de los productos (memoria de precios por hogar),
      //     para estimar costes de la compra y de las comidas. Best-effort.
      final priceLines = <({String name, double quantity, double totalPrice})>[
        for (final it in _items)
          if (it.name.text.trim().isNotEmpty && _num(it.totalPrice.text) > 0)
            (
              name: it.name.text.trim(),
              quantity: _num(it.quantity.text),
              totalPrice: _num(it.totalPrice.text),
            ),
      ];
      if (priceLines.isNotEmpty) {
        await PriceMemory(_client).learnFromTicket(homeId, priceLines);
      }

      // 3. Aprender correcciones: si el nombre corregido difiere del original,
      //    guardamos/actualizamos el alias para el futuro.
      //    Deduplicamos por raw_name (un ticket puede repetir el mismo texto),
      //    porque el upsert no admite dos filas con la misma clave a la vez.
      final aliasByRaw = <String, Map<String, dynamic>>{};
      for (final it in _items) {
        final raw = it.rawName.trim();
        final name = it.name.text.trim();
        final pack = _packOf(it);
        // El tamaño se recuerda para formatos fijos, nunca para peso variable
        // deducido por kg (cada bandeja pesa distinto).
        final learnPack =
            pack != null &&
            !it.packFromUnitPrice &&
            !isSoldByWeight(name, it.category.label) &&
            pack != guessTicketPack(raw, name);
        if (raw.isNotEmpty && name.isNotEmpty && (raw != name || learnPack)) {
          aliasByRaw[raw] = {
            'home_id': homeId,
            'raw_name': raw,
            'correct_name': name,
            'category': it.category.label,
            'pack_size': learnPack ? pack : null,
            'updated_at': DateTime.now().toIso8601String(),
          };
        }
      }
      if (aliasByRaw.isNotEmpty) {
        await _client
            .from('product_aliases')
            .upsert(aliasByRaw.values.toList(), onConflict: 'home_id,raw_name');
      }

      // 4. Esperamos la conciliación por si se guardó muy rápido y añadimos los
      //    productos a la despensa si procede.
      try {
        await _reconcileFuture;
      } catch (_) {}
      if (_addToPantry) {
        try {
          await _addItemsToPantry(homeId);
        } catch (e) {
          debugPrint('No se pudo actualizar la despensa: $e');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(friendlyError(e, context.l.stkPantryError)),
                backgroundColor: Colors.orange,
              ),
            );
          }
        }
      }

      // 5. Quitar de la lista y del carrito lo que trae el ticket. Secundario.
      var crossed = 0;
      try {
        crossed = await ShoppingCheckout(client: _client).clearCoveredByTicket(
          [
            for (final it in _items)
              if (it.name.text.trim().isNotEmpty) it.name.text.trim(),
          ],
          listId: widget.shoppingListId,
          bought: _bought(),
          // Lo que se ve en "De tu lista" menos lo que se desmarcó; si el
          // ticket se editó después, lo nuevo que coincida también se tacha.
          onlyIds: _keepOnList.isEmpty
              ? null
              : {
                  for (final f in _fromList)
                    if (!_keepOnList.contains(f.item.id)) f.item.id!,
                },
        );
      } catch (e) {
        debugPrint('No se pudo tachar de la lista: $e');
      }

      // 5a. Lo que queda en el carrito no salía en el ticket (o salía con
      //     otro nombre): se pregunta para no meterlo dos veces en casa ni
      //     dejarlo olvidado en el carrito.
      if (_addToPantry && mounted) {
        try {
          await _askCartLeftovers(homeId.toString());
        } catch (e) {
          debugPrint('No se pudo revisar el carrito: $e');
        }
      }

      // 5b. Tienda que no es una cadena (Carnicería Paco…): a tus tiendas,
      //     para que sus precios cuenten al comparar. Secundario.
      final newStore = await LocalStoresService(
        _client,
      ).addFromTicket(homeId as String, _merchantController.text);

      if (!mounted) return;
      if (newStore != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l.stkNewStore(newStore))),
        );
      }
      if (crossed > 0) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.stkCrossed(crossed))));
      }
      // 6. Lo comprado ya hecho (pizza, coulant…): ¿a tus preparados?
      await ReadyLearning.offer(
        context,
        _client,
        homeId: homeId,
        bought: [
          for (final it in _items)
            if (it.name.text.trim().isNotEmpty) it.name.text.trim(),
        ],
      );
      if (!mounted) return;
      if (AppColors.warm) {
        Celebrate.show(
          context,
          size: 200,
          image: 'assets/images/fin_ticket.png',
        );
      }
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.nutSaveError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _askCartLeftovers(String homeId) async {
    final checkout = ShoppingCheckout(client: _client);
    final left = await checkout.cartItems(listId: widget.shoppingListId);
    if (left.isEmpty || !mounted) return;
    final choice = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l.stkCartLeft(left.length)),
        content: Text(
          '${left.take(6).map((i) => i.name).join(', ')}'
          '${left.length > 6 ? '…' : ''}\n\n${ctx.l.stkCartLeftHint}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'keep'),
            child: Text(ctx.l.stkCartLeftKeep),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'save'),
            child: Text(ctx.l.stkCartLeftSave),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, 'drop'),
            child: Text(ctx.l.stkCartLeftDrop),
          ),
        ],
      ),
    );
    if (choice == 'drop') {
      await checkout.dropFromList(left);
    } else if (choice == 'save') {
      await checkout.checkoutToPantry(left, homeId: homeId);
      await checkout.dropFromList(left);
    }
  }

  /// Mete los productos del ticket en "En casa" vía [ShoppingCheckout],
  /// conservando los gramos/envases de lo que estuviera en la lista o guardado
  /// en [CountPrefs] y evitando duplicar en la caché offline.
  Future<void> _addItemsToPantry(dynamic homeId) async {
    final hid = homeId.toString();
    if ((await OfflineProvider.instance.inventory.readCached()).isEmpty) {
      try {
        await OfflineProvider.instance.inventory.refreshFromRemote();
      } catch (_) {}
    }
    try {
      await CountPrefs(_client).load(hid);
    } catch (_) {}
    final checkout = ShoppingCheckout(client: _client);
    final toAdd = <ShoppingListItem>[];
    final addedNames = <String>[];
    for (var i = 0; i < _items.length; i++) {
      // Si este producto concreto ya se había guardado desde la lista hace
      // poco, lo saltamos salvo que la persona encendiera el switch a mano.
      if (!_pantryToggledByUser &&
          (_reconcile?.alreadyInPantryIndices.contains(i) ?? false)) {
        continue;
      }
      final it = _items[i];
      final name = it.name.text.trim();
      if (name.isEmpty) continue;
      final qtyRaw = _num(it.quantity.text);
      final qty = qtyRaw > 0 ? qtyRaw : 1.0;
      final candidate = _reconcile?.matchedListItems[i];
      final matched =
          candidate != null &&
              ticketCovers(name, shoppingCleanName(candidate.name))
          ? candidate
          : null;
      var unit = 'unidades';
      var finalQty = qty;
      double? packSize;
      String? imageUrl;
      var itemType =
          it.category == FoodCategory.limpieza ||
              it.category == FoodCategory.hogar
          ? 'hogar'
          : 'comida';
      // Cajas con varias unidades (2 coulants por caja): en casa se cuentan
      // las unidades, no las cajas.
      final units = it.unitsPerPack;
      if (units > 1 && qty == qty.roundToDouble()) finalQty = qty * units;
      final whole = qty == qty.roundToDouble();
      final packMeasure = ticketArrivalMeasure(
        qty,
        it.pack.text,
        unitsPerPack: units,
      );
      if (packMeasure != null) {
        unit = packMeasure.unit;
        finalQty = packMeasure.quantity;
      }
      if (matched != null) {
        imageUrl = matched.imageUrl;
        itemType = matched.itemType;
      }
      // Lo pesado en caja (0,582 kg) manda sobre lo apuntado en la lista.
      if (matched != null && whole) {
        if (matched.packSize != null && matched.packSize! > 0) {
          unit = matched.unit ?? 'unidades';
          packSize = matched.packSize;
          finalQty = qty * matched.packSize!;
        } else if (packMeasure != null) {
          // El tamaño del ticket ("250 g") ya dice cuánto entra.
        } else if (qty == 1 && matched.quantity != null) {
          unit = matched.unit ?? 'unidades';
          finalQty = matched.quantity!;
        } else if (matched.unit != null && !isMeasureUnit(matched.unit)) {
          unit = matched.unit!;
        }
      }
      toAdd.add(
        ShoppingListItem(
          homeId: hid,
          name: name,
          quantity: finalQty,
          unit: unit,
          itemType: itemType,
          category: it.category.label,
          imageUrl: imageUrl,
          packSize: packSize,
        ),
      );
      addedNames.add(name);
    }
    // La foto del súper se busca antes de guardar: lo nuevo entra en casa
    // con id local y después ya no se le podía poner.
    final photos = await _ticketPhotos(hid, [
      for (final i in toAdd)
        if (i.imageUrl == null) i.name,
    ]);
    for (final raw in toAdd) {
      final url = photos[raw.name];
      final item = url == null
          ? raw
          : ShoppingListItem(
              homeId: raw.homeId,
              name: raw.name,
              quantity: raw.quantity,
              unit: raw.unit,
              itemType: raw.itemType,
              category: raw.category,
              imageUrl: url,
              packSize: raw.packSize,
            );
      await checkout.addToPantry(item, homeId: hid);
    }
    if (addedNames.isNotEmpty) {
      await RecentCheckoutStore().record(addedNames);
    }
    unawaited(OfflineProvider.instance.inventory.tryDrain(force: true));
  }

  /// Fotos del súper del ticket (o de los de casa) para [names], todas a la
  /// vez y con poco tiempo cada una: guardar no debe esperar a una foto.
  Future<Map<String, String>> _ticketPhotos(
    String homeId,
    List<String> names,
  ) async {
    if (names.isEmpty) return const {};
    final resolver = ProductPhotoResolver(_client);
    final store = Supermarket.fromMerchant(_merchantController.text)?.key;
    final urls = await Future.wait([
      for (final n in names.take(40))
        resolver
            .photoFor(homeId: homeId, name: n, supermarketKey: store)
            .timeout(const Duration(seconds: 6), onTimeout: () => null)
            .catchError((_) => null),
    ]);
    return {for (final (i, u) in urls.indexed) names[i]: ?u};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(
          widget.ticketId == null ? context.l.ecoScan : context.l.stkEdit,
        ),
      ),
      body: _processing
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CatGlow(
                      child: Image.asset(
                        'assets/images/ilust_ticket.png',
                        width: 128,
                        height: 128,
                        cacheWidth: 384,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const CircularProgressIndicator(),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      context.l.stkReading,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMuted,
                    ),
                  ],
                ),
              ),
            )
          : _hasResult
          ? _buildReview()
          : _buildStart(),
    );
  }

  Widget _buildStart() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 148,
                  height: 148,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.sageBg,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: CatGlow(
                    child: Image.asset(
                      'assets/images/tic_escanear.png',
                      cacheWidth: 360,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                context.l.stkStartTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                context.l.stkStartSub,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMuted,
              ),
              const SizedBox(height: AppSpacing.xxl),
              FilledButton.icon(
                onPressed: () => _pickAndScan(ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined),
                label: Text(context.l.takePhoto),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: AppColors.onTerracotta,
                  minimumSize: const Size.fromHeight(50),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                onPressed: () => _pickAndScan(ImageSource.gallery),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  backgroundColor: AppColors.card,
                  minimumSize: const Size.fromHeight(50),
                  side: BorderSide(color: AppColors.cardEdge),
                ),
                icon: Icon(
                  Icons.photo_library_outlined,
                  color: AppColors.terracottaText,
                ),
                label: Text(context.l.rdGallery),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReview() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: AppTheme.cardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l.stkReview,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                context.l.stkRemember,
                                style: TextStyle(
                                  color: AppColors.inkMuted,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (AppColors.warm) ...[
                          const SizedBox(width: 12),
                          CatGlow(
                            child: Image.asset(
                              'assets/images/tic_listo.png',
                              width: 64,
                              height: 64,
                              cacheWidth: 192,
                              excludeFromSemantics: true,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _merchantController,
                      decoration: _dec(context.l.stkStore),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () async {
                        final now = DateTime.now();
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _purchasedAt,
                          firstDate: DateTime(now.year - 3),
                          lastDate: now,
                        );
                        if (picked != null) {
                          setState(() => _purchasedAt = picked);
                        }
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: InputDecorator(
                        decoration: _dec(context.l.date),
                        child: Text(DateFormat.yMd().format(_purchasedAt)),
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (widget.ticketId == null && _autoSkippedPantry) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.goldBg,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          border: AppElevation.border,
                        ),
                        child: Row(
                          children: [
                            const MiauCharacter(
                              mood: MiauMood.curious,
                              size: 40,
                              float: false,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                context.l.stkAlreadyInPantryNotice,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (widget.ticketId == null)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(context.l.stkAddPantry),
                        subtitle: Text(context.l.stkAddPantrySub),
                        value: _addToPantry,
                        activeThumbColor: AppColors.wood,
                        onChanged: (val) {
                          setState(() {
                            _pantryToggledByUser = true;
                            _addToPantry = val;
                          });
                        },
                      ),
                    if (_fromList.isNotEmpty) ..._fromListSection(),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    context.l.stkProducts(_items.length),
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 1,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => setState(() => _items.add(_ItemRow())),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(context.l.add),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ..._items.asMap().entries.map((e) => _itemCard(e.key, e.value)),
            ],
          ),
        ),
        _bottomBar(),
      ],
    );
  }

  /// "De tu lista": lo que el ticket ha encontrado en la lista de la compra,
  /// marcado para tachar al guardar (sin haber usado el carrito).
  List<Widget> _fromListSection() => [
    const SizedBox(height: 8),
    Text(
      context.l.stkFromList(_fromList.length),
      style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink),
    ),
    Text(
      context.l.stkFromListHint,
      style: TextStyle(fontSize: 12, color: AppColors.inkMuted),
    ),
    for (final f in _fromList)
      CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        dense: true,
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: AppColors.wood,
        value: !_keepOnList.contains(f.item.id),
        title: Text(f.item.name),
        subtitle: f.left == null
            ? null
            : Text(
                context.l.stkFromListLeft(
                  shoppingQtyLabel(
                    f.left,
                    f.item.unit,
                    packSize: f.item.packSize,
                  ),
                ),
              ),
        onChanged: (v) => setState(() {
          if (v == true) {
            _keepOnList.remove(f.item.id);
          } else {
            _keepOnList.add(f.item.id!);
          }
        }),
      ),
  ];

  Widget _itemCard(int index, _ItemRow it) {
    final cmp = comparableTicketPrice(
      quantity: _num(it.quantity.text),
      totalPrice: _num(it.totalPrice.text),
      packSize: it.pack.text,
      name: it.name.text,
      rawName: it.rawName,
    );
    final unitHelper = cmp != null && cmp.unit != null
        ? (it.catalogStoreLabel != null
              ? '${money(cmp.price)}/${cmp.unit} · ${it.catalogStoreLabel}'
              : '${money(cmp.price)}/${cmp.unit}')
        : null;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.cardDecoration(radius: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: it.name,
                  decoration: _dec(context.l.product),
                ),
              ),
              IconButton(
                tooltip: context.l.remove,
                icon: Icon(Icons.close, color: AppColors.expired),
                onPressed: () => setState(() {
                  _items.removeAt(index);
                  it.dispose();
                }),
              ),
            ],
          ),
          if (it.rawName.isNotEmpty && it.rawName != it.name.text)
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 2, left: 4),
                child: Text(
                  context.l.stkRaw(it.rawName),
                  style: TextStyle(color: AppColors.inkMuted, fontSize: 12),
                ),
              ),
            ),
          const SizedBox(height: 8),
          TextField(
            controller: it.pack,
            onChanged: (_) => setState(() {
              it.catalogStoreLabel = null;
              it.packFromUnitPrice = false;
            }),
            decoration: _dec(context.l.stkPackSize).copyWith(
              hintText: context.l.stkPackSizeHint,
              helperText: unitHelper,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<FoodCategory>(
                  initialValue: it.category,
                  isExpanded: true,
                  decoration: _dec(context.l.category),
                  items: [
                    for (final c in FoodCategory.values)
                      DropdownMenuItem(
                        value: c,
                        child: Text(
                          '${c.emoji} ${context.l.foodCategory(c.name)}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (c) => it.category = c ?? it.category,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 70,
                child: TextField(
                  controller: it.quantity,
                  onChanged: (_) => setState(() {}),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec(context.l.stkQty),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 90,
                child: TextField(
                  controller: it.totalPrice,
                  onChanged: (_) => setState(() {}),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec(currencySymbol()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.total,
                  style: TextStyle(color: AppColors.inkMuted),
                ),
                Text(
                  money(_total),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: _saving
                    ? null
                    : widget.ticketId == null
                    ? _save
                    : () => _saveEdit(widget.ticketId!),
                child: _saving
                    ? const CircularProgressIndicator()
                    : Text(context.l.stkSave),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _dec(String label) => InputDecoration(
    labelText: label,
    isDense: true,
    filled: true,
    fillColor: AppColors.cream,
    border: SoftInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );
}

/// La del ticket si es una de las nuestras; si no ("otros"…), la que
/// sugiere el nombre del producto o, si tampoco, lo que ponía el ticket
/// ([raw], a veces en catalán: "XOCOLATA").
FoodCategory guessTicketCategory(
  String fromTicket,
  String name, [
  String? raw,
]) {
  // Los tickets guardan el nombre ("Lácteos"); la IA da la clave ("lacteos").
  final key = CategoryIcons.normalize(fromTicket);
  for (final c in FoodCategory.values) {
    if (c == FoodCategory.otros) continue;
    if (c.name == key || CategoryIcons.normalize(c.label) == key) return c;
  }
  final byName = CategoryIcons.categoryFor(name);
  if (byName != FoodCategory.otros || raw == null) return byName;
  return CategoryIcons.categoryFor(raw);
}

class _ItemRow {
  final String rawName;

  /// Unidades dentro de cada paquete (2 coulants por caja): En casa guarda
  /// paquetes × unidades. 1 si el ticket no lo dice.
  final int unitsPerPack;
  final TextEditingController name;
  FoodCategory category;
  final TextEditingController quantity;
  final TextEditingController totalPrice;

  /// Tamaño del envase ("500 g", "1,5 L"): sin él, dos formatos del mismo
  /// producto parecen una subida de precio.
  final TextEditingController pack;

  /// `true` cuando el peso se dedujo a partir del `€/kg` (no se memoriza en aliases).
  bool packFromUnitPrice;

  /// Nombre del súper cuyo catálogo sirvió para estimar el peso/tamaño.
  String? catalogStoreLabel;

  _ItemRow({
    this.rawName = '',
    this.unitsPerPack = 1,
    String name = '',
    String category = '',
    String quantity = '1',
    String totalPrice = '',
    String pack = '',
    this.packFromUnitPrice = false,
  }) : name = TextEditingController(text: name),
       pack = TextEditingController(text: pack),
       category = guessTicketCategory(category, name, rawName),
       quantity = TextEditingController(text: quantity),
       totalPrice = TextEditingController(text: totalPrice);

  void dispose() {
    name.dispose();
    quantity.dispose();
    totalPrice.dispose();
    pack.dispose();
  }
}

/// Unidades por paquete que devuelve la lectura del ticket (entero entre 1 y
/// 24; cualquier otra cosa cuenta como 1).
int ticketUnitsPerPack(Object? raw) {
  final n = raw is num ? raw : num.tryParse(raw?.toString() ?? '');
  if (n == null || n != n.roundToDouble() || n < 1 || n > 24) return 1;
  return n.toInt();
}
