import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../utils/friendly_error.dart';
import '../services/local_stores.dart';
import '../services/nearby_stores_service.dart';
import '../theme/app_theme.dart';
import '../theme/soft_input_border.dart';

/// Resultado de la ficha: guardada (con sus datos) o quitada del hogar.
sealed class LocalStoreSheetResult {}

class LocalStoreSaved extends LocalStoreSheetResult {
  LocalStoreSaved(this.store);
  final LocalStore store;
}

class LocalStoreRemoved extends LocalStoreSheetResult {}

/// Abre la ficha de una tienda propia: foto, dirección, punto en el mapa y si
/// se enseña a otros al buscar súpers cerca. Sin [homeId] no se sube foto.
Future<LocalStoreSheetResult?> showLocalStoreSheet(
  BuildContext context,
  LocalStore store, {
  String? homeId,
  NearbyStoresService? geo,
}) => showModalBottomSheet<LocalStoreSheetResult>(
  context: context,
  backgroundColor: AppColors.cream,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _LocalStoreSheet(store: store, homeId: homeId, geo: geo),
);

class _LocalStoreSheet extends StatefulWidget {
  const _LocalStoreSheet({required this.store, this.homeId, this.geo});
  final LocalStore store;
  final String? homeId;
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
  late String? _photoUrl = widget.store.photoUrl;
  bool _uploading = false;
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
    photoUrl: _photoUrl,
  );

  /// Sube una foto de la galería al bucket recipe-images (carpeta del hogar).
  Future<void> _pickPhoto() async {
    final homeId = widget.homeId;
    if (homeId == null || _uploading) return;
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      imageQuality: 82,
    );
    if (file == null || !mounted) return;
    setState(() {
      _uploading = true;
      _error = null;
    });
    try {
      final bytes = await file.readAsBytes();
      final ext = file.name.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
      final path =
          '$homeId/store_${DateTime.now().millisecondsSinceEpoch}.$ext';
      final storage = Supabase.instance.client.storage.from('recipe-images');
      await storage.uploadBinary(
        path,
        bytes,
        fileOptions: FileOptions(
          contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
        ),
      );
      if (!mounted) return;
      setState(() => _photoUrl = storage.getPublicUrl(path));
    } catch (e) {
      if (mounted)
        setState(() => _error = friendlyError(e, context.l.hhSaveError));
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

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
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Container(
                  width: 56,
                  height: 56,
                  color: AppColors.sageBg,
                  alignment: Alignment.center,
                  child: _uploading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : _photoUrl == null
                      ? Icon(Icons.storefront_outlined, color: AppColors.sage)
                      : Image.network(
                          _photoUrl!,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.storefront_outlined,
                            color: AppColors.sage,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Wrap(
                  spacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: widget.homeId == null || _uploading
                          ? null
                          : _pickPhoto,
                      icon: const Icon(Icons.photo_library_outlined, size: 18),
                      label: Text(
                        _photoUrl == null ? l.lsPhotoAdd : l.lsPhotoChange,
                      ),
                    ),
                    if (_photoUrl != null && !_uploading)
                      TextButton(
                        onPressed: () => setState(() => _photoUrl = null),
                        child: Text(l.lsPhotoRemove),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _address,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _findAddress(),
            decoration: InputDecoration(
              labelText: l.lsAddress,
              isDense: true,
              border: SoftInputBorder(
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
