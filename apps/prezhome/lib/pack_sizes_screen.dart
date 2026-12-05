import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/supermarket.dart';
import 'services/cook_pantry_memory.dart';
import 'services/count_prefs.dart';
import 'services/home_supermarkets.dart';
import 'services/shelf_life_memory.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/kitchen_zones.dart';
import 'utils/measure_format.dart';
import 'widgets/empty_state.dart';
import 'widgets/shopping/pack_size_dialog.dart';
import 'widgets/supermarket_badge.dart';

typedef _StorePack = ({String store, String key, PackMeasure pack});
typedef _CookPref = ({
  String recipeId,
  String recipeTitle,
  String key,
  CookPantryPref pref,
});

/// Todo lo que la app ha aprendido del hogar, en un sitio: lo que trae cada
/// envase en cada súper, lo que gasta cada receta de la despensa y cómo se
/// cuenta cada producto. Se puede cambiar o borrar (y la app vuelve a
/// calcularlo sola).
class _Learned {
  const _Learned({
    required this.packs,
    required this.storePacks,
    required this.cooking,
    required this.modes,
    required this.stores,
    this.shelf = const [],
    this.zones = const [],
  });

  final List<({String key, PackMeasure pack})> packs;
  final List<_StorePack> storePacks;
  final List<_CookPref> cooking;
  final List<({String key, CountMode mode})> modes;
  final List<({String key, String zone, int days})> shelf;
  final List<({String key, String zone})> zones;

  /// Súper del hogar, el principal primero.
  final List<String> stores;

  bool get isEmpty =>
      packs.isEmpty &&
      storePacks.isEmpty &&
      cooking.isEmpty &&
      modes.isEmpty &&
      shelf.isEmpty &&
      zones.isEmpty;
}

/// Mi hogar > Lo que ha aprendido la app.
class PackSizesScreen extends StatefulWidget {
  const PackSizesScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<PackSizesScreen> createState() => _PackSizesScreenState();
}

class _PackSizesScreenState extends State<PackSizesScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<_Learned> _future = _load();

  Future<_Learned> _load() async {
    final prefs = CountPrefs(_client);
    final results = await Future.wait<Object>([
      prefs.packs(widget.homeId),
      prefs.storePackList(widget.homeId),
      CookPantryMemory(_client).listAll(widget.homeId),
      prefs.modeList(widget.homeId),
      HomeSupermarkets(_client).load(),
      ShelfLifeMemory(_client).shelfList(widget.homeId),
      ShelfLifeMemory(_client).zoneList(widget.homeId),
    ]);
    final home = results[4] as ({String? homeId, List<String> keys});
    return _Learned(
      packs: results[0] as List<({String key, PackMeasure pack})>,
      storePacks: results[1] as List<_StorePack>,
      cooking: results[2] as List<_CookPref>,
      modes: results[3] as List<({String key, CountMode mode})>,
      stores: home.keys,
      shelf: results[5] as List<({String key, String zone, int days})>,
      zones: results[6] as List<({String key, String zone})>,
    );
  }

  void _reload() => setState(() => _future = _load());

  static String _label(String key) =>
      key.isEmpty ? key : key[0].toUpperCase() + key.substring(1);

  /// Cambia o pone el envase de [name] en [store] (null: cualquier súper).
  Future<void> _edit(String name, PackMeasure? current, String? store) async {
    final pack = await askPackSize(
      context,
      name: _label(name),
      current: current,
      store: store,
    );
    if (pack == null || !mounted) return;
    try {
      await CountPrefs(
        _client,
      ).savePack(widget.homeId, name, pack, store: store);
    } catch (e) {
      _error(e);
      return;
    }
    _reload();
  }

  Future<void> _add(List<String> stores) async {
    var store = stores.isEmpty ? null : stores.first;
    if (stores.isNotEmpty) {
      final picked = await showModalBottomSheet<String>(
        context: context,
        backgroundColor: AppColors.cream,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  ctx.l.learnedWhichStore,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              for (final k in stores)
                ListTile(
                  leading: _badge(k),
                  title: Text(Supermarket.labelFor(k)),
                  onTap: () => Navigator.of(ctx).pop(k),
                ),
              ListTile(
                leading: const Icon(Icons.storefront_outlined),
                title: Text(ctx.l.learnedAnyStore),
                onTap: () => Navigator.of(ctx).pop(''),
              ),
            ],
          ),
        ),
      );
      if (picked == null || !mounted) return;
      store = picked.isEmpty ? null : picked;
    }
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _NameDialog(),
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    await _edit(name.trim(), null, store);
  }

  Future<void> _undoable(
    String message,
    Future<void> Function() remove,
    Future<void> Function() restore,
  ) async {
    try {
      await remove();
    } catch (e) {
      _error(e);
      return;
    }
    _reload();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(
            label: context.l.undo,
            onPressed: () async {
              try {
                await restore();
              } catch (_) {}
              if (mounted) _reload();
            },
          ),
        ),
      );
  }

  void _error(Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(friendlyError(e, context.l.couldNotUpdate)),
        backgroundColor: AppColors.expired,
      ),
    );
  }

  Widget _badge(String store) {
    final s = Supermarket.byKey(store);
    return s == null
        ? const Icon(Icons.storefront_outlined)
        : SupermarketBadge(supermarket: s, size: 28);
  }

  Widget _title(String text, {Widget? leading}) => Padding(
    padding: const EdgeInsets.fromLTRB(4, AppSpacing.lg, 4, AppSpacing.sm),
    child: Row(
      children: [
        if (leading != null) ...[leading, const SizedBox(width: 10)],
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _card(List<Widget> tiles) => Container(
    decoration: AppTheme.cardDecoration(),
    child: Material(
      type: MaterialType.transparency,
      child: Column(
        children: [
          for (final (i, t) in tiles.indexed) ...[
            if (i > 0) Divider(height: 1, color: AppColors.line),
            t,
          ],
        ],
      ),
    ),
  );

  Widget _tile({
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    required VoidCallback onRemove,
  }) => ListTile(
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(subtitle),
    onTap: onTap,
    trailing: IconButton(
      tooltip: context.l.remove,
      icon: Icon(Icons.delete_outline, color: AppColors.inkMuted),
      onPressed: onRemove,
    ),
  );

  String _modeLabel(CountMode m) => switch (m) {
    CountMode.pack => context.l.shopCountPack,
    CountMode.piece => context.l.shopCountPiece,
    CountMode.weight => context.l.shopCountWeight,
  };

  List<Widget> _packSections(_Learned d) {
    final byStore = <String, List<_StorePack>>{};
    for (final p in d.storePacks) {
      byStore.putIfAbsent(p.store, () => []).add(p);
    }
    final order = [
      for (final k in d.stores)
        if (byStore.containsKey(k)) k,
      for (final k in byStore.keys)
        if (!d.stores.contains(k)) k,
    ];
    final out = <Widget>[];
    for (final store in order) {
      out
        ..add(_title(Supermarket.labelFor(store), leading: _badge(store)))
        ..add(
          _card([
            for (final p in byStore[store]!)
              _tile(
                title: _label(p.key),
                subtitle: formatQuantityUnit(p.pack.size, p.pack.unit),
                onTap: () => _edit(p.key, p.pack, store),
                onRemove: () => _undoable(
                  context.l.shopRemovedOne(_label(p.key)),
                  () => CountPrefs(
                    _client,
                  ).removeStorePack(widget.homeId, store, p.key),
                  () => CountPrefs(
                    _client,
                  ).savePack(widget.homeId, p.key, p.pack, store: store),
                ),
              ),
          ]),
        );
    }
    if (d.packs.isNotEmpty) {
      out
        ..add(
          _title(
            context.l.learnedAnyStore,
            leading: Icon(Icons.storefront_outlined, color: AppColors.inkMuted),
          ),
        )
        ..add(
          _card([
            for (final p in d.packs)
              _tile(
                title: _label(p.key),
                subtitle: formatQuantityUnit(p.pack.size, p.pack.unit),
                onTap: () => _edit(p.key, p.pack, null),
                onRemove: () => _undoable(
                  context.l.shopRemovedOne(_label(p.key)),
                  () => CountPrefs(_client).removePack(widget.homeId, p.key),
                  () => CountPrefs(
                    _client,
                  ).savePack(widget.homeId, p.key, p.pack),
                ),
              ),
          ]),
        );
    }
    return out;
  }

  List<Widget> _cookingSection(_Learned d) {
    if (d.cooking.isEmpty) return const [];
    final byRecipe = <String, List<_CookPref>>{};
    for (final c in d.cooking) {
      byRecipe.putIfAbsent(c.recipeId, () => []).add(c);
    }
    final memory = CookPantryMemory(_client);
    return [
      _sectionHeader(context.l.learnedCooking, context.l.learnedCookingSub),
      for (final rows in byRecipe.values) ...[
        _title(rows.first.recipeTitle),
        _card([
          for (final c in rows)
            _tile(
              title: _label(c.key),
              subtitle: c.pref.skip
                  ? context.l.pcNotUsed
                  : context.l.learnedPerRecipe(
                      formatQuantityUnit(c.pref.perServing, c.pref.unit),
                    ),
              onRemove: () => _undoable(
                context.l.shopRemovedOne(_label(c.key)),
                () => memory.forget(widget.homeId, c.recipeId, c.key),
                () => memory.put(widget.homeId, c.recipeId, c.key, c.pref),
              ),
            ),
        ]),
      ],
    ];
  }

  List<Widget> _modesSection(_Learned d) {
    if (d.modes.isEmpty) return const [];
    return [
      _sectionHeader(context.l.learnedCounting, context.l.learnedCountingSub),
      _card([
        for (final m in d.modes)
          _tile(
            title: _label(m.key),
            subtitle: _modeLabel(m.mode),
            onRemove: () => _undoable(
              context.l.shopRemovedOne(_label(m.key)),
              () => CountPrefs(_client).removePack(widget.homeId, m.key),
              () => CountPrefs(_client).save(widget.homeId, m.key, m.mode),
            ),
          ),
      ]),
    ];
  }

  String _zoneLabel(String zone) {
    for (final z in KitchenZone.values) {
      if (z.filterKey == zone) return context.l.kitchenZone(z.name);
    }
    return zone;
  }

  List<Widget> _shelfSection(_Learned d) {
    if (d.shelf.isEmpty) return const [];
    final memory = ShelfLifeMemory(_client);
    return [
      _sectionHeader(context.l.learnedExpiry, context.l.learnedExpirySub),
      const SizedBox(height: AppSpacing.sm),
      _card([
        for (final e in d.shelf)
          _tile(
            title: _label(e.key),
            subtitle:
                '${_zoneLabel(e.zone)} · ${context.l.learnedDays(e.days)}',
            onRemove: () => _undoable(
              context.l.shopRemovedOne(_label(e.key)),
              () => memory.forgetShelf(widget.homeId, e.key, e.zone),
              () => memory.remember(
                homeId: widget.homeId,
                name: e.key,
                zone: e.zone,
                days: e.days,
              ),
            ),
          ),
      ]),
    ];
  }

  List<Widget> _zonesSection(_Learned d) {
    if (d.zones.isEmpty) return const [];
    final memory = ShelfLifeMemory(_client);
    return [
      _sectionHeader(context.l.learnedZones, context.l.learnedZonesSub),
      const SizedBox(height: AppSpacing.sm),
      _card([
        for (final z in d.zones)
          _tile(
            title: _label(z.key),
            subtitle: _zoneLabel(z.zone),
            onRemove: () => _undoable(
              context.l.shopRemovedOne(_label(z.key)),
              () => memory.forgetZone(widget.homeId, z.key),
              () => memory.rememberZone(
                homeId: widget.homeId,
                name: z.key,
                zone: z.zone,
              ),
            ),
          ),
      ]),
    ];
  }

  Widget _sectionHeader(String title, String sub) => Padding(
    padding: const EdgeInsets.fromLTRB(4, AppSpacing.xl, 4, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.display.copyWith(fontSize: 20)),
        const SizedBox(height: 4),
        Text(sub, style: TextStyle(color: AppColors.inkMuted, fontSize: 13)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_Learned>(
      future: _future,
      builder: (context, snap) {
        final data = snap.data;
        return Scaffold(
          backgroundColor: AppColors.cream,
          appBar: AppBar(
            title: Text(context.l.hhLearned),
            actions: [
              IconButton(
                tooltip: context.l.packsAdd,
                icon: const Icon(Icons.add_rounded),
                onPressed: () => _add(data?.stores ?? const []),
              ),
            ],
          ),
          body: () {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError || data == null) {
              return Center(
                child: Text(friendlyError(snap.error, context.l.couldNotLoad)),
              );
            }
            if (data.isEmpty) {
              return EmptyState(
                image: 'assets/images/ilust_envases.png',
                title: context.l.hhLearned,
                message: context.l.learnedEmpty,
                actionLabel: context.l.packsAdd,
                onAction: () => _add(data.stores),
              );
            }
            final packs = _packSections(data);
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xxxl,
              ),
              children: [
                Text(
                  context.l.hhLearnedSub,
                  style: TextStyle(color: AppColors.inkMuted),
                ),
                _sectionHeader(context.l.hhPacks, context.l.hhPacksSub),
                if (packs.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: Text(
                      context.l.packsEmpty,
                      style: TextStyle(color: AppColors.inkMuted),
                    ),
                  )
                else
                  ...packs,
                ..._cookingSection(data),
                ..._zonesSection(data),
                ..._shelfSection(data),
                ..._modesSection(data),
              ],
            );
          }(),
        );
      },
    );
  }
}

/// Pide el nombre del producto. Es dueño de su controlador (se libera al
/// cerrarse el diálogo, no justo después de showDialog).
class _NameDialog extends StatefulWidget {
  const _NameDialog();

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  final TextEditingController _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _ok() => Navigator.of(context).pop(_name.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cream,
      title: Text(context.l.packsAdd),
      content: TextField(
        controller: _name,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(hintText: context.l.packsNameHint),
        onSubmitted: (_) => _ok(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l.cancel),
        ),
        FilledButton(onPressed: _ok, child: Text(context.l.add)),
      ],
    );
  }
}
