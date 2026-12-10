import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/supermarket.dart';
import '../../services/home_country.dart';
import '../../services/nearby_stores_service.dart';
import '../../services/product_search_service.dart';
import '../../services/store_comparison.dart';
import '../../theme/app_section.dart';
import '../../theme/app_theme.dart';
import '../../utils/money.dart';
import '../food_image.dart';
import '../segmented_pill.dart';
import '../supermarket_badge.dart';
import '../../theme/soft_input_border.dart';

/// Carga la comparación para un subconjunto concreto de catálogos/tiendas.
typedef ScopedBasketLoader =
    Future<BasketComparison> Function(
      List<String> catalogs, {
      Set<String>? allowedHomeStores,
      bool includeTickets,
    });

/// Hoja "¿Dónde sale más barata?": compara cada producto por igual cantidad y
/// formato entre súpers, deja filtrar por zona ("Cerca de ti" / viaje) o por
/// los súper del hogar, alternar "Misma cantidad" / "En caja" y repartir en 2.
class StoreComparisonSheet extends StatefulWidget {
  const StoreComparisonSheet({
    super.key,
    required this.load,
    required this.itemNames,
    this.currentStore,
    this.homeStores = const [],
    this.nearbyService,
    this.loadForStores,
    this.onPickStore,
    this.onSplitIntoTwoLists,
  });

  final Future<BasketComparison> Function() load;

  /// Nombres de la lista comparada, en el mismo orden.
  final List<String> itemNames;

  /// Súper principal del hogar ("mercadona"), si hay.
  final String? currentStore;

  /// Súpers guardados del hogar ("Tus súpers").
  final List<String> homeStores;

  /// Servicio de ubicación/ciudad para el modo "Cerca de ti".
  final NearbyStoresService? nearbyService;

  /// Cargador filtrado para "Cerca de ti" y "Tus súpers".
  final ScopedBasketLoader? loadForStores;

  final ValueChanged<String>? onPickStore;

  /// Separa los productos encontrados en 2 listas del hogar (una por súper).
  final Future<void> Function(TwoStoreSplit split)? onSplitIntoTwoLists;

  @override
  State<StoreComparisonSheet> createState() => _StoreComparisonSheetState();
}

class _StoreComparisonSheetState extends State<StoreComparisonSheet> {
  late Future<BasketComparison> _future = widget.load();
  String? _open;
  int _tab = 0; // 0 = 1 súper, 1 = Repartir en 2
  // Siempre lo que pagas en caja: envases enteros, redondeando hacia arriba.
  static const _basis = CompareBasis.checkoutTotal;
  CompareScope _scope = CompareScope.all;
  NearbyStoresResult? _nearby;
  bool _locating = false;
  bool _editingPlace = false;
  String? _locationNotice;
  final TextEditingController _placeController = TextEditingController();
  int _loadSeq = 0;
  bool _userChangedScope = false;
  String? _storeA;
  String? _storeB;
  bool _splitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.loadForStores != null && widget.nearbyService != null) {
      unawaited(_restoreSavedScope());
    }
  }

  @override
  void dispose() {
    _placeController.dispose();
    super.dispose();
  }

  Future<void> _restoreSavedScope() async {
    final service = widget.nearbyService;
    if (service == null) return;
    final results = await (
      service.loadSavedScope(),
      service.loadCachedNearby(),
    ).wait;
    if (!mounted || _userChangedScope) return;
    final savedScope = results.$1;
    final cached = results.$2;
    if (cached != null) {
      setState(() => _nearby = cached);
    }
    if (savedScope == CompareScope.nearby && cached != null) {
      _applyScope(
        CompareScope.nearby,
        nearby: cached,
        save: false,
        user: false,
      );
    } else if (savedScope == CompareScope.mine &&
        widget.homeStores.isNotEmpty) {
      _applyScope(CompareScope.mine, save: false, user: false);
    }
  }

  void _applyScope(
    CompareScope scope, {
    NearbyStoresResult? nearby,
    bool save = true,
    bool user = true,
  }) {
    final seq = ++_loadSeq;
    if (user) _userChangedScope = true;
    setState(() {
      _scope = scope;
      if (nearby != null) _nearby = nearby;
      _locationNotice = null;
      _editingPlace = false;
      _storeA = null;
      _storeB = null;
      _open = null;
    });
    if (save) {
      unawaited(widget.nearbyService?.saveScope(scope));
    }

    if (scope == CompareScope.all || widget.loadForStores == null) {
      setState(() => _future = widget.load());
      return;
    }

    if (scope == CompareScope.mine) {
      final homeSet = widget.homeStores.toSet();
      final catalogs = catalogKeysForStores(widget.homeStores);
      setState(() {
        _future = widget.loadForStores!(
          catalogs,
          allowedHomeStores: homeSet,
          includeTickets: true,
        );
      });
      return;
    }

    final currentNearby = _nearby;
    if (currentNearby != null) {
      _loadNearbyComparison(currentNearby);
    } else {
      unawaited(_detectByGps(expectedSeq: seq));
    }
  }

  void _loadNearbyComparison(NearbyStoresResult n) {
    final includeTickets =
        n.countryCode.toUpperCase() ==
        HomeCountry.current.value.code.toUpperCase();
    setState(() {
      _future = widget.loadForStores!(
        n.catalogKeys,
        allowedHomeStores: n.storeKeys.toSet(),
        includeTickets: includeTickets,
      );
    });
  }

  Future<void> _detectByGps({int? expectedSeq}) async {
    final service = widget.nearbyService;
    if (service == null || _locating) return;
    final seq = expectedSeq ?? ++_loadSeq;
    setState(() {
      _locating = true;
      _locationNotice = null;
    });
    try {
      final res = await service.findNearCurrentLocation();
      if (!mounted) return;
      setState(() {
        _nearby = res;
        _locating = false;
        _editingPlace = false;
        _locationNotice = null;
      });
      if (_scope == CompareScope.nearby && seq == _loadSeq) {
        _loadNearbyComparison(res);
      }
    } catch (e) {
      if (!mounted) return;
      final kind = e is NearbyLocationException
          ? e.kind
          : NearbyLocationErrorKind.unavailable;
      setState(() {
        _locating = false;
        if (_nearby == null) _editingPlace = true;
        _locationNotice = _locationErrorText(context.l, kind);
      });
    }
  }

  Future<void> _searchPlace(String raw) async {
    final query = raw.trim();
    final service = widget.nearbyService;
    if (query.isEmpty || service == null || _locating) return;
    FocusScope.of(context).unfocus();
    final seq = ++_loadSeq;
    setState(() {
      _locating = true;
      _locationNotice = null;
    });
    try {
      final res = await service.findNearQuery(query);
      if (!mounted) return;
      setState(() {
        _nearby = res;
        _locating = false;
        _editingPlace = false;
        _locationNotice = null;
        _storeA = null;
        _storeB = null;
        _open = null;
      });
      if (_scope == CompareScope.nearby && seq == _loadSeq) {
        _loadNearbyComparison(res);
      }
    } catch (e) {
      if (!mounted) return;
      final kind = e is NearbyLocationException
          ? e.kind
          : NearbyLocationErrorKind.placeNotFound;
      setState(() {
        _locating = false;
        _editingPlace = true;
        _locationNotice = _locationErrorText(context.l, kind);
      });
    }
  }

  String _locationErrorText(AppLocalizations l, NearbyLocationErrorKind kind) =>
      switch (kind) {
        NearbyLocationErrorKind.placeNotFound => l.shopComparePlaceNotFound,
        NearbyLocationErrorKind.network => l.shopCompareError,
        _ => l.shopCompareLocationDenied,
      };

  void _retry() => _applyScope(_scope, save: false);

  void _toggle(String store) =>
      setState(() => _open = _open == store ? null : store);

  Future<void> _split(TwoStoreSplit split) async {
    final cb = widget.onSplitIntoTwoLists;
    if (cb == null || _splitting) return;
    setState(() => _splitting = true);
    try {
      await cb(split);
    } finally {
      if (mounted) setState(() => _splitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final showScopes = widget.loadForStores != null;
    final waitingNearby =
        _scope == CompareScope.nearby && (_locating || _nearby == null);

    return SectionScope.wrap(
      context,
      section: AppSection.compra,
      child: _sheet(context, l, showScopes, waitingNearby),
    );
  }

  Widget _sheet(
    BuildContext context,
    AppLocalizations l,
    bool showScopes,
    bool waitingNearby,
  ) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.86,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scroll) {
        if (waitingNearby) {
          return ListView(
            controller: scroll,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: [
              Text(l.shopCompareTitle, style: AppTextStyles.headline),
              if (showScopes) ...[
                const SizedBox(height: AppSpacing.sm),
                _ScopeBar(
                  scope: _scope,
                  showNearby: widget.nearbyService != null,
                  showMine: widget.homeStores.isNotEmpty,
                  onSelect: (s) => _applyScope(s),
                ),
              ],
              if (_scope == CompareScope.nearby) ...[
                const SizedBox(height: AppSpacing.sm),
                _NearbyBanner(
                  nearby: _nearby,
                  locating: _locating,
                  editing: _editingPlace,
                  notice: _locationNotice,
                  controller: _placeController,
                  onStartEdit: () => setState(() {
                    _editingPlace = true;
                    _placeController.text = _nearby?.placeLabel ?? '';
                  }),
                  onCancelEdit: _nearby == null
                      ? null
                      : () => setState(() {
                          _editingPlace = false;
                          _locationNotice = null;
                        }),
                  onRefreshGps: () => _detectByGps(),
                  onSubmitPlace: _searchPlace,
                ),
              ],
              if (_locating) ...[
                const SizedBox(height: 36),
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 12),
                Text(
                  l.shopCompareLocating,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMuted,
                ),
              ],
            ],
          );
        }

        return FutureBuilder<BasketComparison>(
          future: _future,
          builder: (context, snap) {
            final children = <Widget>[
              Text(l.shopCompareTitle, style: AppTextStyles.headline),
              if (showScopes) ...[
                const SizedBox(height: AppSpacing.sm),
                _ScopeBar(
                  scope: _scope,
                  showNearby: widget.nearbyService != null,
                  showMine: widget.homeStores.isNotEmpty,
                  onSelect: (s) => _applyScope(s),
                ),
              ],
              if (_scope == CompareScope.nearby) ...[
                const SizedBox(height: AppSpacing.sm),
                _NearbyBanner(
                  nearby: _nearby,
                  locating: _locating,
                  editing: _editingPlace,
                  notice: _locationNotice,
                  controller: _placeController,
                  onStartEdit: () => setState(() {
                    _editingPlace = true;
                    _placeController.text = _nearby?.placeLabel ?? '';
                  }),
                  onCancelEdit: _nearby == null
                      ? null
                      : () => setState(() {
                          _editingPlace = false;
                          _locationNotice = null;
                        }),
                  onRefreshGps: () => _detectByGps(),
                  onSubmitPlace: _searchPlace,
                ),
              ],
              const SizedBox(height: AppSpacing.md),
            ];
            if (snap.connectionState != ConnectionState.done) {
              children.add(
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(child: CircularProgressIndicator()),
                ),
              );
            } else if (snap.hasError) {
              children.addAll([
                Text(l.shopCompareError, style: AppTextStyles.bodyMuted),
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton(
                    onPressed: _retry,
                    child: Text(l.shopCompareRetry),
                  ),
                ),
              ]);
            } else if (snap.data!.isEmpty) {
              if (_scope == CompareScope.nearby && _nearby != null) {
                children.addAll([
                  Text(
                    l.shopCompareNearbyEmpty(_nearby!.placeLabel),
                    style: AppTextStyles.body,
                  ),
                  ..._nearbyNoCatalogNote(snap.data!),
                  const SizedBox(height: AppSpacing.md),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton(
                      onPressed: () => _applyScope(CompareScope.all),
                      child: Text(l.shopCompareShowAll),
                    ),
                  ),
                ]);
              } else {
                children.add(
                  Text(l.shopCompareEmpty, style: AppTextStyles.body),
                );
              }
            } else {
              children.addAll(_results(snap.data!));
            }
            return ListView(
              controller: scroll,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: children,
            );
          },
        );
      },
    );
  }

  List<Widget> _nearbyNoCatalogNote(BasketComparison c) {
    if (_scope != CompareScope.nearby || _nearby == null) return const [];
    final covered = {
      for (final b in [...c.ranked, ...c.partial]) homeKeyForCatalog(b.store),
    };
    final extra = [
      for (final s in _nearby!.stores)
        if (!covered.contains(s.key)) Supermarket.labelFor(s.key),
    ];
    if (extra.isEmpty) return const [];
    return [
      const SizedBox(height: AppSpacing.sm),
      Text(
        context.l.shopCompareNearbyNoCatalog(extra.join(', ')),
        style: AppTextStyles.labelMuted,
      ),
    ];
  }

  List<Widget> _results(BasketComparison c) {
    final l = context.l;
    final autoSplit = computeTwoStoreSplit(
      c,
      basis: _basis,
      storeA: _storeA,
      storeB: _storeB,
    );
    final effectiveTab = autoSplit == null ? 0 : _tab;

    return [
      if (autoSplit != null) ...[
        SegmentedPill(
          labels: [l.shopCompareOneStore, l.shopCompareTwoStores],
          selected: effectiveTab,
          onChanged: (i) => setState(() => _tab = i),
        ),
        const SizedBox(height: AppSpacing.sm),
      ],
      const SizedBox(height: AppSpacing.xs),
      if (effectiveTab == 0)
        ..._singleStoreList(c)
      else if (autoSplit != null)
        ..._twoStoreView(c, autoSplit),
      ..._nearbyNoCatalogNote(c),
      const SizedBox(height: AppSpacing.md),
      Text(l.shopCompareNote, style: AppTextStyles.labelMuted),
    ];
  }

  List<Widget> _singleStoreList(BasketComparison c) {
    final l = context.l;
    final ranked = c.rankedFor(_basis);
    final distances = _scope == CompareScope.nearby
        ? _nearby?.distancesByStore ?? const <String, int>{}
        : const <String, int>{};

    Widget card(StoreBasket b, {bool cheapest = false, bool partial = false}) {
      final key = homeKeyForCatalog(b.store);
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: _StoreCard(
          basket: b,
          comparison: c,
          basis: _basis,
          cheapest: cheapest,
          partial: partial,
          isMain: key == widget.currentStore,
          distanceMeters: distances[key],
          expanded: _open == b.store,
          itemNames: widget.itemNames,
          onTap: () => _toggle(b.store),
          onPick: partial || widget.onPickStore == null
              ? null
              : () => widget.onPickStore!(key),
        ),
      );
    }

    return [
      if (c.common.isNotEmpty) ...[
        Text(
          l.shopCompareCommon(c.common.length),
          style: AppTextStyles.bodyMuted,
        ),
        const SizedBox(height: AppSpacing.md),
      ],
      for (final (i, b) in ranked.indexed)
        card(b, cheapest: i == 0 && ranked.length > 1),
      if (c.partial.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        Text(l.shopComparePartial, style: AppTextStyles.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        for (final b in c.partial) card(b, partial: true),
      ],
    ];
  }

  List<Widget> _twoStoreView(BasketComparison c, TwoStoreSplit split) {
    final l = context.l;
    final marketA = _marketFor(split.storeA);
    final marketB = _marketFor(split.storeB);
    final distances = _scope == CompareScope.nearby
        ? _nearby?.distancesByStore ?? const <String, int>{}
        : const <String, int>{};
    final canSplit =
        widget.onSplitIntoTwoLists != null &&
        split.linesA.isNotEmpty &&
        split.linesB.isNotEmpty;

    void pickA(String store) {
      setState(() {
        if (store == split.storeB) {
          _storeB = split.storeA;
        } else {
          _storeB = split.storeB;
        }
        _storeA = store;
      });
    }

    void pickB(String store) {
      setState(() {
        if (store == split.storeA) {
          _storeA = split.storeB;
        } else {
          _storeA = split.storeA;
        }
        _storeB = store;
      });
    }

    return [
      Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: AppTheme.surfaceDecoration(
          radius: AppRadius.md,
          elevation: 1,
          color: split.savings > 0.01 ? AppColors.sageBg : AppColors.card,
        ),
        child: Row(
          children: [
            _PairBadges(storeA: split.storeA, storeB: split.storeB),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    split.savings > 0.01
                        ? l.shopCompareSplitSave(money(split.savings))
                        : l.shopCompareSplitSame,
                    style: AppTextStyles.title.copyWith(
                      color: split.savings > 0.01
                          ? AppColors.sage
                          : AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.shopCompareSplitCombined(money(split.combinedTotal)),
                    style: AppTextStyles.labelMuted,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      if (split.selectableStores.length > 2) ...[
        const SizedBox(height: AppSpacing.md),
        _PairSelector(
          stores: split.selectableStores,
          selected: split.storeA,
          onSelect: pickA,
        ),
        const SizedBox(height: AppSpacing.xs),
        _PairSelector(
          stores: split.selectableStores,
          selected: split.storeB,
          onSelect: pickB,
        ),
      ],
      const SizedBox(height: AppSpacing.md),
      _SplitStoreCard(
        store: split.storeA,
        label: marketA.label,
        market: marketA.market,
        distanceMeters: distances[homeKeyForCatalog(split.storeA)],
        total: split.totalA,
        lines: split.linesA,
        basis: _basis,
        itemNames: widget.itemNames,
      ),
      const SizedBox(height: AppSpacing.sm),
      _SplitStoreCard(
        store: split.storeB,
        label: marketB.label,
        market: marketB.market,
        distanceMeters: distances[homeKeyForCatalog(split.storeB)],
        total: split.totalB,
        lines: split.linesB,
        basis: _basis,
        itemNames: widget.itemNames,
      ),
      if (split.missingIndices.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        Text(
          l.shopCompareSplitMissing(
            [
              for (final i in split.missingIndices) widget.itemNames[i],
            ].join(', '),
          ),
          style: AppTextStyles.labelMuted,
        ),
      ],
      if (widget.onSplitIntoTwoLists != null) ...[
        const SizedBox(height: AppSpacing.md),
        FilledButton.icon(
          onPressed: canSplit && !_splitting ? () => _split(split) : null,
          icon: _splitting
              ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: SectionColors.of(AppSection.compra).onColor,
                  ),
                )
              : const Icon(Icons.call_split_rounded, size: 18),
          label: Text(l.shopCompareSplitBtn),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            backgroundColor: SectionColors.of(AppSection.compra).color,
            foregroundColor: SectionColors.of(AppSection.compra).onColor,
          ),
        ),
      ],
    ];
  }
}

({Supermarket? market, String label}) _marketFor(String store) {
  final key = homeKeyForCatalog(store);
  final market = Supermarket.byKey(key);
  return (market: market, label: market?.label ?? Supermarket.labelFor(key));
}

class _ScopeBar extends StatelessWidget {
  const _ScopeBar({
    required this.scope,
    required this.showNearby,
    required this.showMine,
    required this.onSelect,
  });

  final CompareScope scope;
  final bool showNearby;
  final bool showMine;
  final ValueChanged<CompareScope> onSelect;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final sec = SectionColors.of(AppSection.compra);
    Widget pill(CompareScope value, IconData icon, String label) {
      final active = scope == value;
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onSelect(value),
          borderRadius: BorderRadius.circular(999),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: active ? sec.tint : AppColors.card,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: active ? sec.color : AppColors.cardEdge,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: active ? sec.text : AppColors.inkMuted,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: AppTextStyles.label.copyWith(
                    color: active ? sec.text : AppColors.ink,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (showNearby)
          pill(
            CompareScope.nearby,
            Icons.near_me_rounded,
            l.shopCompareScopeNearby,
          ),
        if (showMine)
          pill(
            CompareScope.mine,
            Icons.storefront_outlined,
            l.shopCompareScopeMine,
          ),
        pill(CompareScope.all, Icons.public_rounded, l.shopCompareScopeAll),
      ],
    );
  }
}

class _NearbyBanner extends StatelessWidget {
  const _NearbyBanner({
    required this.nearby,
    required this.locating,
    required this.editing,
    required this.notice,
    required this.controller,
    required this.onStartEdit,
    required this.onCancelEdit,
    required this.onRefreshGps,
    required this.onSubmitPlace,
  });

  final NearbyStoresResult? nearby;
  final bool locating;
  final bool editing;
  final String? notice;
  final TextEditingController controller;
  final VoidCallback onStartEdit;
  final VoidCallback? onCancelEdit;
  final VoidCallback onRefreshGps;
  final ValueChanged<String> onSubmitPlace;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final showForm = nearby == null || editing;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: AppTheme.surfaceDecoration(
        radius: AppRadius.md,
        elevation: 0,
        color: AppColors.card,
      ),
      child: showForm
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (notice != null) ...[
                  Text(
                    notice!,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.terracottaText,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        enabled: !locating,
                        textInputAction: TextInputAction.search,
                        onSubmitted: onSubmitPlace,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: l.shopComparePlaceHint,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: SoftInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    FilledButton(
                      onPressed: locating
                          ? null
                          : () => onSubmitPlace(controller.text),
                      style: FilledButton.styleFrom(
                        backgroundColor: SectionColors.of(
                          AppSection.compra,
                        ).color,
                        foregroundColor: SectionColors.of(
                          AppSection.compra,
                        ).onColor,
                      ),
                      child: Text(l.shopCompareSearch),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: locating ? null : onRefreshGps,
                      icon: const Icon(Icons.my_location_rounded, size: 16),
                      label: Text(l.shopCompareUseGps),
                    ),
                    if (onCancelEdit != null)
                      TextButton(
                        onPressed: locating ? null : onCancelEdit,
                        child: Text(l.cancel),
                      ),
                  ],
                ),
              ],
            )
          : Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: SectionColors.of(AppSection.compra).text,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nearby!.placeLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyStrong,
                      ),
                      Text(
                        l.shopCompareNearbyCount(nearby!.stores.length),
                        style: AppTextStyles.labelMuted,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: locating ? null : onRefreshGps,
                  tooltip: l.shopCompareUseGps,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.my_location_rounded, size: 18),
                ),
                IconButton(
                  onPressed: locating ? null : onStartEdit,
                  tooltip: l.shopCompareChangePlace,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.edit_location_alt_outlined, size: 18),
                ),
              ],
            ),
    );
  }
}

class _PairBadges extends StatelessWidget {
  const _PairBadges({required this.storeA, required this.storeB});

  final String storeA;
  final String storeB;

  @override
  Widget build(BuildContext context) {
    final ma = _marketFor(storeA).market;
    final mb = _marketFor(storeB).market;
    return SizedBox(
      width: 56,
      height: 36,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 2,
            child: ma != null
                ? SupermarketBadge(supermarket: ma, size: 32)
                : Icon(
                    Icons.storefront_outlined,
                    size: 32,
                    color: AppColors.woodDark,
                  ),
          ),
          Positioned(
            left: 22,
            top: 2,
            child: mb != null
                ? SupermarketBadge(supermarket: mb, size: 32)
                : Icon(
                    Icons.storefront_outlined,
                    size: 32,
                    color: AppColors.woodDark,
                  ),
          ),
        ],
      ),
    );
  }
}

class _PairSelector extends StatelessWidget {
  const _PairSelector({
    required this.stores,
    required this.selected,
    required this.onSelect,
  });

  final List<String> stores;
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final sec = SectionColors.of(AppSection.compra);
    // Súpers en filas que saltan de línea: nada que deslizar.
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final store in stores)
          Builder(
            builder: (context) {
              final active = store == selected;
              final info = _marketFor(store);
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onSelect(store),
                  borderRadius: BorderRadius.circular(999),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: active ? sec.tint : AppColors.card,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: active ? sec.color : AppColors.cardEdge,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (info.market != null) ...[
                          SupermarketBadge(supermarket: info.market!, size: 18),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          info.label,
                          style: AppTextStyles.label.copyWith(
                            color: active ? sec.text : AppColors.ink,
                            fontWeight: active
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

class _SplitStoreCard extends StatelessWidget {
  const _SplitStoreCard({
    required this.store,
    required this.label,
    required this.market,
    required this.total,
    required this.lines,
    required this.basis,
    required this.itemNames,
    this.distanceMeters,
  });

  final String store;
  final String label;
  final Supermarket? market;
  final int? distanceMeters;
  final double total;
  final List<SplitLine> lines;
  final CompareBasis basis;
  final List<String> itemNames;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: AppTheme.surfaceDecoration(
        radius: AppRadius.md,
        elevation: 1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (market != null)
                SupermarketBadge(supermarket: market!, size: 32)
              else
                Icon(
                  Icons.storefront_outlined,
                  size: 32,
                  color: AppColors.woodDark,
                ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: AppTextStyles.title),
                    Text(
                      [
                        l.shopCompareFound(lines.length, itemNames.length),
                        if (distanceMeters != null)
                          formatDistance(distanceMeters!),
                      ].join(' · '),
                      style: AppTextStyles.labelMuted,
                    ),
                  ],
                ),
              ),
              Text(
                money(total),
                style: AppTextStyles.numeric(
                  AppTextStyles.title,
                ).copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          if (lines.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            for (final line in lines)
              _LineRow(
                line: line.chosen,
                query: itemNames[line.itemIndex],
                basis: basis,
                badgeText: line.saved > 0.01
                    ? '−${money(line.saved)}'
                    : (line.alternative == null
                          ? l.shopCompareSplitOnlyHere
                          : null),
                badgePositive: line.saved > 0.01,
              ),
          ],
        ],
      ),
    );
  }
}

class _StoreCard extends StatelessWidget {
  const _StoreCard({
    required this.basket,
    required this.comparison,
    required this.basis,
    required this.cheapest,
    required this.partial,
    required this.isMain,
    required this.expanded,
    required this.itemNames,
    required this.onTap,
    this.distanceMeters,
    this.onPick,
  });

  final StoreBasket basket;
  final BasketComparison comparison;
  final CompareBasis basis;
  final bool cheapest;
  final bool partial;
  final bool isMain;
  final int? distanceMeters;
  final bool expanded;
  final List<String> itemNames;
  final VoidCallback onTap;
  final VoidCallback? onPick;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final sec = SectionColors.of(AppSection.compra);
    final key = homeKeyForCatalog(basket.store);
    final market = Supermarket.byKey(key);
    final label = market?.label ?? Supermarket.labelFor(key);
    final extra = comparison.extraOver(basket, basis: basis);
    final total = partial
        ? basket.totalForBasis(basis)
        : comparison.comparableTotal(basket, basis: basis);
    final missing = [
      for (var i = 0; i < itemNames.length; i++)
        if (!basket.lines.containsKey(i)) i,
    ];
    final sub = [
      l.shopCompareFound(basket.found, comparison.itemCount),
      if (missing.length == 1)
        l.shopCompareMissingOne(itemNames[missing.first].toLowerCase())
      else if (missing.length > 1)
        l.shopCompareMissingMany(missing.length),
      if (distanceMeters != null) formatDistance(distanceMeters!),
      if (isMain) l.shopCompareIsMain,
    ].join(' · ');
    final lines = basket.lines.values.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    return Container(
      decoration:
          AppTheme.surfaceDecoration(
            radius: AppRadius.md,
            elevation: cheapest ? 2 : 1,
          ).copyWith(
            border: cheapest
                ? Border.all(
                    color: sec.color.withValues(alpha: 0.55),
                    width: 1.5,
                  )
                : null,
          ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    if (market != null)
                      SupermarketBadge(supermarket: market, size: 40)
                    else
                      Icon(
                        Icons.storefront_outlined,
                        size: 40,
                        color: AppColors.woodDark,
                      ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label, style: AppTextStyles.title),
                          const SizedBox(height: 2),
                          Text(
                            sub,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelMuted,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          money(total),
                          style: AppTextStyles.numeric(
                            AppTextStyles.title,
                          ).copyWith(fontSize: 20, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        if (cheapest)
                          _Pill(
                            text: l.shopCompareCheapest,
                            fg: sec.onColor,
                            bg: sec.color,
                          )
                        else if (!partial && extra > 0.005)
                          Text(
                            '+${money(extra)}',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.terracottaText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 4),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (expanded) ...[
              Divider(height: 1, thickness: 1, color: AppColors.cardEdge),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xs,
                  AppSpacing.md,
                  AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (n, line) in lines.indexed) ...[
                      if (n > 0 && !storeCompareCompactRows)
                        Divider(
                          height: 1,
                          thickness: 1,
                          color: AppColors.cardEdge.withValues(alpha: 0.6),
                        ),
                      _LineRow(
                        line: line,
                        query: itemNames[line.index],
                        basis: basis,
                        counted:
                            partial ||
                            comparison.common.isEmpty ||
                            comparison.common.contains(line.index),
                      ),
                    ],
                    for (final i in missing) ...[
                      if (!storeCompareCompactRows)
                        Divider(
                          height: 1,
                          thickness: 1,
                          color: AppColors.cardEdge.withValues(alpha: 0.6),
                        ),
                      _MissingRow(name: itemNames[i]),
                    ],
                    if (onPick != null && !isMain) ...[
                      const SizedBox(height: AppSpacing.md),
                      FilledButton.icon(
                        onPressed: onPick,
                        icon: const Icon(Icons.storefront_rounded, size: 18),
                        label: Text(l.shopCompareSetMain),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                          backgroundColor: sec.color,
                          foregroundColor: sec.onColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Filas en formato ticket (una línea, foto pequeña) en vez de foto + detalle.
/// Opción B de la propuesta; la A es la de por defecto.
bool storeCompareCompactRows = false;

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.fg, required this.bg});

  final String text;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      text,
      style: AppTextStyles.label.copyWith(
        fontSize: 12,
        color: fg,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

String _capitalized(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

String _squash(String s) => s.toLowerCase().replaceAll(RegExp(r'\s+'), '');

/// Nombre del producto del súper sin repetir el formato: "Vino blanco 1 l"
/// en vez de "Vino blanco 1 l · 1 L".
String productLineText(SupermarketProduct p, String? packLabel) {
  final name = p.displayName;
  final pack = packLabel ?? p.quantity;
  if (pack == null || pack.trim().isEmpty) return name;
  if (_squash(name).contains(_squash(pack))) return name;
  return '$name · $pack';
}

class _LineRow extends StatelessWidget {
  const _LineRow({
    required this.line,
    required this.query,
    required this.basis,
    this.badgeText,
    this.badgePositive = false,
    this.counted = true,
  });

  /// `false` si la línea no entra en el total (no la tienen todos los súpers).
  final bool counted;
  final BasketLine line;
  final String query;
  final CompareBasis basis;
  final String? badgeText;
  final bool badgePositive;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final p = line.product;
    final ticket = isTicketPrice(p);
    final detail = ticket
        ? l.shopCompareFromTickets
        : productLineText(p, line.packLabel);
    final cost = line.costFor(basis);
    final perPack = line.packs > 1 && p.price != null
        ? '${line.packs} × ${money(p.price!)}'
        : null;
    final compact = storeCompareCompactRows;

    final priceStyle = AppTextStyles.numeric(
      AppTextStyles.bodyStrong,
    ).copyWith(color: counted ? null : AppColors.inkMuted);
    final badge = !counted
        ? _Pill(
            text: l.shopCompareNotCounted,
            fg: AppColors.inkMuted,
            bg: AppColors.iconTile,
          )
        : badgeText == null
        ? null
        : _Pill(
            text: badgeText!,
            fg: badgePositive ? AppColors.sage : AppColors.inkMuted,
            bg: badgePositive ? AppColors.sageBg : AppColors.iconTile,
          );

    if (compact) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            FoodImage(
              name: query,
              imageUrl: p.imageUrl,
              size: 30,
              radius: 8,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: AppSpacing.sm),
            if (line.packs > 1) ...[
              Text(
                '${line.packs}×',
                style: AppTextStyles.bodyStrong.copyWith(
                  color: SectionColors.of(AppSection.compra).text,
                ),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Text(
                _capitalized(query),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body,
              ),
            ),
            if (badge != null) ...[badge, const SizedBox(width: 6)],
            Text(money(cost), style: priceStyle),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          FoodImage(
            name: query,
            imageUrl: p.imageUrl,
            size: 48,
            radius: 12,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _capitalized(query),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyStrong,
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMuted,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(money(cost), style: priceStyle),
              if (perPack != null)
                Text(
                  perPack,
                  style: AppTextStyles.labelMuted.copyWith(fontSize: 12),
                ),
              if (badge != null) ...[const SizedBox(height: 2), badge],
            ],
          ),
        ],
      ),
    );
  }
}

class _MissingRow extends StatelessWidget {
  const _MissingRow({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final compact = storeCompareCompactRows;
    final size = compact ? 30.0 : 48.0;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? 5 : 10),
      child: Row(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppColors.iconTile,
              borderRadius: BorderRadius.circular(compact ? 8 : 12),
            ),
            child: Icon(
              Icons.remove_shopping_cart_outlined,
              size: compact ? 16 : 22,
              color: AppColors.inkMuted,
            ),
          ),
          SizedBox(width: compact ? AppSpacing.sm : AppSpacing.md),
          Expanded(
            child: Text(
              _capitalized(name),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: (compact ? AppTextStyles.body : AppTextStyles.bodyStrong)
                  .copyWith(color: AppColors.inkMuted),
            ),
          ),
          Text(
            l.shopCompareNotHere,
            style: AppTextStyles.labelMuted.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
