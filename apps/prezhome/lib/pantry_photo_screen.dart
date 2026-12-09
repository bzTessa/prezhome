import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/shopping_list_item.dart';
import 'services/home_country.dart';
import 'services/offline_provider.dart';
import 'services/product_photo_resolver.dart';
import 'services/shelf_life.dart';
import 'services/shelf_life_memory.dart';
import 'services/shopping_checkout.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/kitchen_zones.dart';
import 'utils/offline_actions.dart';
import 'utils/pantry_photo.dart';
import 'widgets/cat_glow.dart';
import 'widgets/food_image.dart';

/// Foto de la nevera, el congelador o la despensa: la IA lista lo que ve y
/// aquí se revisa (qué guardar, cuántos, en qué zona y hasta cuándo) antes de
/// añadirlo a la despensa. Devuelve cuántos productos se guardaron.
class PantryPhotoScreen extends StatefulWidget {
  const PantryPhotoScreen({super.key});

  @override
  State<PantryPhotoScreen> createState() => _PantryPhotoScreenState();
}

/// Zonas que se pueden elegir para lo que sale en la foto.
const _zones = ['Nevera', 'Congelador', 'Despensa', 'Especias'];

class _PantryPhotoScreenState extends State<PantryPhotoScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  final _picker = ImagePicker();

  bool _processing = false;
  bool _saving = false;
  bool _hasResult = false;
  Uint8List? _photo;
  String _note = '';
  String? _homeId;

  /// Dónde está hecha la foto: zona por defecto de todas las filas.
  String? _place;
  List<_Row> _rows = [];

  @override
  void dispose() {
    for (final r in _rows) {
      r.name.dispose();
    }
    super.dispose();
  }

  Future<String> _home() async {
    if (_homeId != null) return _homeId!;
    final user = _client.auth.currentUser;
    if (user == null) throw 'No autenticado';
    final p = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .single();
    return _homeId = p['home_id'] as String;
  }

  Future<void> _pickAndAnalyze(ImageSource source) async {
    final l = context.l;
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 80,
      );
      if (file == null) return;
      setState(() => _processing = true);
      final bytes = await file.readAsBytes();
      _photo = bytes;
      final res = await _client.functions.invoke(
        'analyze-meal',
        body: {
          'mode': 'pantry',
          'image_base64': base64Encode(bytes),
          'mime_type': file.mimeType ?? 'image/jpeg',
          ...HomeCountry.aiLocale,
        },
      );
      final data = res.data;
      if (data is! Map || data['meal'] is! Map) {
        throw _errorFrom(data) ?? l.ppCantRead;
      }
      await _applyResult(Map<String, dynamic>.from(data['meal'] as Map));
    } on FunctionException catch (e) {
      _snack(_errorFrom(e.details) ?? l.ppCantRead);
    } catch (e) {
      _snack(friendlyError(e, l.ppCantRead));
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  String? _errorFrom(dynamic d) {
    if (d is Map && d['error'] != null) return d['error'].toString();
    if (d is String && d.trim().isNotEmpty) {
      try {
        final m = jsonDecode(d);
        if (m is Map && m['error'] != null) return m['error'].toString();
      } catch (_) {}
      return d;
    }
    return null;
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: AppColors.expired),
    );
  }

  Future<void> _applyResult(Map<String, dynamic> result) async {
    await ShelfLifeMemory.ensureLoaded(_client);
    final inv = OfflineProvider.instance.inventory;
    if ((await inv.readCached()).isEmpty) {
      try {
        await inv.refreshFromRemote();
      } catch (_) {}
    }
    final have = [
      for (final m in await inv.readCached()) (m['name'] ?? '').toString(),
    ];
    final place = pantryPhotoPlace(result['place']);
    for (final r in _rows) {
      r.name.dispose();
    }
    final rows = [
      for (final it in pantryPhotoItems(result['items']))
        _Row(
          name: it.name,
          quantity: it.quantity,
          zone: place ?? ShelfLife.pantryZoneFor(name: it.name),
          have: alreadyInPantry(it.name, have),
        ),
    ];
    if (!mounted) return;
    setState(() {
      _place = place;
      _rows = rows;
      _note = (result['note'] ?? '').toString();
      _hasResult = true;
    });
    unawaited(_loadPhotos(rows));
  }

  /// Foto del súper de cada producto mientras se revisa; se guarda con ella.
  Future<void> _loadPhotos(List<_Row> rows) async {
    try {
      final home = await _home();
      final resolver = ProductPhotoResolver(_client);
      for (final r in rows) {
        if (!mounted || !_rows.contains(r)) return;
        final url = await resolver.photoFor(homeId: home, name: r.name.text);
        if (url != null && mounted) setState(() => r.imageUrl = url);
      }
    } catch (_) {
      // Sin foto se queda el dibujo del producto.
    }
  }

  void _setPlace(String zone) {
    setState(() {
      _place = zone;
      for (final r in _rows) {
        if (!r.zoneByHand) r.zone = zone;
      }
    });
  }

  Future<void> _pickZone(_Row r) async {
    final exp = r.expires;
    final zone = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final z in _zones)
              ListTile(
                leading: Image.asset(
                  KitchenZone.byFilterKey(z)!.assetPath,
                  width: 36,
                  height: 36,
                  cacheWidth: 108,
                ),
                title: Text(_zoneLabel(ctx, z)),
                trailing: z == r.zone ? const Icon(Icons.check_rounded) : null,
                onTap: () => Navigator.pop(ctx, z),
              ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.event_outlined),
              title: Text(ctx.l.ppChangeDate),
              trailing: exp == null
                  ? null
                  : Text(DateFormat.MMMd().format(exp)),
              onTap: () => Navigator.pop(ctx, '_date'),
            ),
          ],
        ),
      ),
    );
    if (zone == '_date') return _pickDate(r);
    if (zone == null || zone == r.zone) return;
    setState(() {
      r.zone = zone;
      r.zoneByHand = true;
    });
  }

  Future<void> _pickDate(_Row r) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: r.expires ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) setState(() => r.expiresByHand = picked);
  }

  Future<void> _save() async {
    final chosen = [
      for (final r in _rows)
        if (r.include && r.name.text.trim().isNotEmpty) r,
    ];
    if (chosen.isEmpty) return;
    setState(() => _saving = true);
    final saveError = context.l.ppSaveError;
    try {
      final home = await _home();
      final memory = ShelfLifeMemory(_client);
      final checkout = ShoppingCheckout(client: _client);
      final repo = OfflineProvider.instance.inventory;
      var seq = 0;
      for (final r in chosen) {
        final name = r.name.text.trim();
        // Movido a mano a otra zona: se aprende para la próxima vez.
        if (r.zoneByHand) {
          await memory.rememberZone(homeId: home, name: name, zone: r.zone);
        }
        final change = await checkout.addToPantry(
          ShoppingListItem(
            homeId: home,
            name: name,
            quantity: r.quantity,
            unit: 'unidades',
            itemType: 'comida',
            category: r.zone,
            imageUrl: r.imageUrl,
          ),
          homeId: home,
        );
        final date = r.expiresByHand;
        if (change.created && date != null) {
          final day = date.toIso8601String().substring(0, 10);
          await repo.applyLocalWrite(
            buildUpdateOp(
              table: kInventoryTable,
              id: change.inventoryId,
              changes: r.zone == 'Congelador'
                  ? {'best_before': day}
                  : {'expiration_date': day},
              nowMillis: DateTime.now().millisecondsSinceEpoch,
              seq: seq++,
            ),
          );
        }
      }
      unawaited(repo.tryDrain(force: true));
      if (mounted) Navigator.of(context).pop(chosen.length);
    } catch (e) {
      _snack(friendlyError(e, saveError));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  static String _zoneLabel(BuildContext context, String zone) {
    final z = KitchenZone.byFilterKey(zone);
    return z == null ? zone : context.l.kitchenZone(z.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.ppTitle)),
      body: _processing
          ? _buildLoading()
          : _hasResult
          ? _buildReview()
          : _buildStart(),
    );
  }

  Widget _drawing(double size) => CatGlow(
    child: Image.asset(
      'assets/images/zona_nevera.png',
      width: size,
      height: size,
      cacheWidth: (size * 3).round(),
      fit: BoxFit.contain,
    ),
  );

  Widget _buildLoading() => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _drawing(128),
        const SizedBox(height: AppSpacing.md),
        const CircularProgressIndicator(),
        const SizedBox(height: AppSpacing.md),
        Text(context.l.ppLooking, style: AppTextStyles.bodyMuted),
      ],
    ),
  );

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
                    color: AppColors.peachBg,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: _drawing(120),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                context.l.ppStartTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                context.l.ppStartSub,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMuted,
              ),
              const SizedBox(height: AppSpacing.xl),
              FilledButton.icon(
                onPressed: () => _pickAndAnalyze(ImageSource.camera),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: AppColors.onTerracotta,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                icon: const Icon(Icons.camera_alt_outlined),
                label: Text(context.l.takePhoto),
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => _pickAndAnalyze(ImageSource.gallery),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  minimumSize: const Size.fromHeight(50),
                  side: BorderSide(color: AppColors.cardEdge, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(context.l.rdGallery),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReview() {
    final count = _rows.where((r) => r.include).length;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: AppTheme.cardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_photo != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(
                          _photo!,
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Text(
                      context.l.ppReview,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _note.isEmpty
                          ? context.l.ppReviewSub
                          : '${context.l.ppReviewSub} $_note',
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      context.l.ppPlace,
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final z in _zones.take(3))
                          ChoiceChip(
                            label: Text(_zoneLabel(context, z)),
                            selected: _place == z,
                            onSelected: (_) => _setPlace(z),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (_rows.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    context.l.ppNothing,
                    style: TextStyle(color: AppColors.inkMuted),
                  ),
                ),
              if (_rows.isNotEmpty)
                Container(
                  decoration: AppTheme.cardDecoration(),
                  child: Column(
                    children: [
                      for (var i = 0; i < _rows.length; i++) ...[
                        if (i > 0)
                          Divider(height: 1, color: AppColors.line, indent: 64),
                        _rowTile(_rows[i]),
                      ],
                    ],
                  ),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => setState(
                    () => _rows.add(
                      _Row(
                        name: '',
                        quantity: 1,
                        zone: _place ?? 'Despensa',
                        have: false,
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(context.l.ppAddRow),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.card,
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving || count == 0 ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: AppColors.onTerracotta,
                  minimumSize: const Size.fromHeight(50),
                ),
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.l.ppSave(count)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _rowTile(_Row r) {
    final muted = TextStyle(color: AppColors.inkMuted, fontSize: 12.5);
    final exp = r.expires;
    final frozen = r.zone == 'Congelador';
    final date = exp == null ? null : DateFormat.MMMd().format(exp);
    final sub = <Widget>[
      _Pill(
        label:
            '${_zoneLabel(context, r.zone)} · '
            '${date == null ? context.l.ppNoDate : (frozen ? context.l.ppBestBefore(date) : context.l.ppExpires(date))}',
        onTap: () => _pickZone(r),
        semantics: context.l.ppChangeZone,
      ),
      if (r.have) Text(context.l.ppHave, style: muted),
    ];
    return Opacity(
      opacity: r.include ? 1 : 0.55,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 8, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: r.include,
              onChanged: (v) => setState(() => r.include = v ?? false),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: FoodImage(
                name: r.name.text,
                imageUrl: r.imageUrl,
                size: 40,
                radius: 10,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: r.name,
                    maxLines: null,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: context.l.ppName,
                      contentPadding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: sub,
                  ),
                ],
              ),
            ),
            _Stepper(
              value: r.quantity,
              onChanged: (v) => setState(() => r.quantity = v),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row {
  _Row({
    required String name,
    required this.quantity,
    required this.zone,
    required this.have,
  }) : name = TextEditingController(text: name),
       include = !have;

  final TextEditingController name;
  double quantity;
  String zone;
  bool zoneByHand = false;

  /// Ya había algo igual en casa: sale desmarcado.
  final bool have;
  bool include;
  String? imageUrl;
  DateTime? expiresByHand;

  /// Caducidad propuesta (aprendida del hogar o por tipo de alimento y zona),
  /// salvo que se haya elegido a mano.
  DateTime? get expires =>
      expiresByHand ?? ShelfLife.estimateDate(name.text, zone);
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.onTap,
    required this.semantics,
  });

  final String label;
  final VoidCallback onTap;
  final String semantics;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semantics,
      child: Material(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12.5, color: AppColors.ink),
                ),
                const SizedBox(width: 2),
                Icon(
                  Icons.expand_more_rounded,
                  size: 16,
                  color: AppColors.inkMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final n = value.round();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: context.l.ppLess,
          onPressed: n > 1 ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove_rounded, size: 18),
        ),
        Text('$n', style: const TextStyle(fontWeight: FontWeight.w700)),
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: context.l.ppMore,
          onPressed: () => onChanged(value + 1),
          icon: const Icon(Icons.add_rounded, size: 18),
        ),
      ],
    );
  }
}
