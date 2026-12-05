import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../services/local_stores.dart';
import '../services/nearby_stores_service.dart';
import '../theme/app_theme.dart';

/// Resultado de la ficha: guardada (con sus datos) o quitada del hogar.
sealed class LocalStoreSheetResult {}

class LocalStoreSaved extends LocalStoreSheetResult {
  LocalStoreSaved(this.store);
  final LocalStore store;
}

class LocalStoreRemoved extends LocalStoreSheetResult {}

/// Abre la ficha de una tienda propia: dirección, punto en el mapa y si se
/// enseña a otros al buscar súpers cerca.
Future<LocalStoreSheetResult?> showLocalStoreSheet(
  BuildContext context,
  LocalStore store, {
  NearbyStoresService? geo,
}) => showModalBottomSheet<LocalStoreSheetResult>(
  context: context,
  backgroundColor: AppColors.cream,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _LocalStoreSheet(store: store, geo: geo),
);

class _LocalStoreSheet extends StatefulWidget {
  const _LocalStoreSheet({required this.store, this.geo});
  final LocalStore store;
  final NearbyStoresService? geo;

  @override
  State<_LocalStoreSheet> createState() => _LocalStoreSheetState();
}

class _LocalStoreSheetState extends State<_LocalStoreSheet> {
  late final _address = TextEditingController(text: widget.store.address);
  late final NearbyStoresService _geo = widget.geo ?? NearbyStoresService();
  late double? _lat = widget.store.lat;
  late double? _lon = widget.store.lon;
  late bool _shared = widget.store.shared;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  LocalStore get _current => LocalStore(
    id: widget.store.id,
    name: widget.store.name,
    address: _address.text,
    lat: _lat,
    lon: _lon,
    shared: _shared,
  );

  Future<void> _findAddress() async {
    final q = _address.text.trim();
    if (q.isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final hit = await _geo.geocodeAddress(q);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (hit == null) {
        _error = context.l.lsNotFound;
      } else {
        _lat = hit.lat;
        _lon = hit.lon;
      }
    });
  }

  Future<void> _useHere() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final pos = await _geo.currentPosition();
      if (!mounted) return;
      setState(() {
        _lat = pos.lat;
        _lon = pos.lon;
      });
    } catch (_) {
      if (mounted) setState(() => _error = context.l.shopCompareLocationDenied);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final hasPlace = _lat != null && _lon != null;
    final placeColor = hasPlace ? AppColors.sage : AppColors.inkMuted;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.store.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          Text(
            l.lsTitle,
            style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _address,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _findAddress(),
            decoration: InputDecoration(
              labelText: l.lsAddress,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              suffixIcon: IconButton(
                tooltip: l.lsFindAddress,
                onPressed: _busy ? null : _findAddress,
                icon: const Icon(Icons.search_rounded),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              OutlinedButton.icon(
                onPressed: _busy ? null : _useHere,
                icon: _busy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location_rounded, size: 18),
                label: Text(l.lsHere),
              ),
              OutlinedButton.icon(
                onPressed: () => launchUrl(
                  _current.mapsUri,
                  mode: LaunchMode.externalApplication,
                ),
                icon: const Icon(Icons.map_outlined, size: 18),
                label: Text(l.lsOpenMaps),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                hasPlace ? Icons.place_rounded : Icons.place_outlined,
                size: 18,
                color: placeColor,
              ),
              const SizedBox(width: 6),
              Text(
                hasPlace ? l.lsOnMap : l.lsNoPlace,
                style: AppTextStyles.label.copyWith(color: placeColor),
              ),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 6),
            Text(
              _error!,
              style: AppTextStyles.label.copyWith(
                color: AppColors.terracottaText,
              ),
            ),
          ],
          const SizedBox(height: 4),
          SwitchListTile(
            value: _shared,
            onChanged: (v) => setState(() => _shared = v),
            contentPadding: EdgeInsets.zero,
            title: Text(l.lsShared),
            subtitle: Text(
              l.lsSharedHint,
              style: TextStyle(color: AppColors.inkMuted, fontSize: 12),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(LocalStoreRemoved()),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.terracottaText,
                ),
                child: Text(l.lsRemove),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () =>
                    Navigator.of(context).pop(LocalStoreSaved(_current)),
                child: Text(l.save),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
