import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/l10n.dart';
import '../services/person_avatars.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';

/// Color de fondo y de letra de cada persona: el mismo en su círculo, su
/// inicial y su trozo del reparto.
(Color, Color) personColors(String name) {
  final palette = [
    (AppColors.terracottaBg, AppColors.terracottaText),
    (AppColors.sageBg, AppColors.sage),
    (AppColors.goldBg, AppColors.ink),
    (AppColors.lilacBg, AppColors.lilac),
    (AppColors.frostBg, AppColors.frost),
  ];
  return palette[name.hashCode.abs() % palette.length];
}

/// Círculo de una persona de casa: su dibujo si lo eligió, si no su inicial.
class PersonAvatar extends StatelessWidget {
  const PersonAvatar({
    super.key,
    required this.name,
    this.id,
    this.avatarKey,
    this.size = 36,
  });

  final String name;

  /// Para buscar su dibujo en [PersonAvatars]. Sin id, solo la inicial.
  final String? id;

  /// Dibujo concreto (en el selector); gana a [id].
  final String? avatarKey;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = personColors(name);
    final key = avatarKey ?? PersonAvatars.keyFor(id);
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: AppElevation.border,
      ),
      child: key == null
          ? Text(
              initial,
              style: TextStyle(
                fontSize: size * 0.42,
                fontWeight: FontWeight.w800,
                color: fg,
              ),
            )
          : PersonAvatars.isPhoto(key)
          ? Image.network(
              key,
              width: size,
              height: size,
              fit: BoxFit.cover,
              cacheWidth: (size * 3).round(),
              errorBuilder: (_, _, _) => Text(
                initial,
                style: TextStyle(
                  fontSize: size * 0.42,
                  fontWeight: FontWeight.w800,
                  color: fg,
                ),
              ),
            )
          : Image.asset(
              PersonAvatars.asset(key),
              width: size,
              height: size,
              fit: BoxFit.cover,
              cacheWidth: (size * 3).round(),
              errorBuilder: (_, _, _) => Text(
                initial,
                style: TextStyle(
                  fontSize: size * 0.42,
                  fontWeight: FontWeight.w800,
                  color: fg,
                ),
              ),
            ),
    );
  }
}

/// Resultado del selector: [key] null = volver a la inicial.
class AvatarChoice {
  const AvatarChoice(this.key);
  final String? key;
}

/// Hoja para elegir el dibujo de [name]. Devuelve null si se cierra sin
/// guardar.
///
/// Con [onUploadPhoto] ofrece también subir una foto propia: recibe los
/// bytes y devuelve la URL subida.
Future<AvatarChoice?> showAvatarPicker(
  BuildContext context, {
  required String name,
  String? current,
  Future<String> Function(Uint8List bytes)? onUploadPhoto,
}) => showModalBottomSheet<AvatarChoice>(
  context: context,
  isScrollControlled: true,
  backgroundColor: AppColors.cream,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
  ),
  builder: (ctx) => AvatarPickerContent(
    name: name,
    current: current,
    onUploadPhoto: onUploadPhoto,
    onDone: (c) => Navigator.of(ctx).pop(c),
  ),
);

class AvatarPickerContent extends StatefulWidget {
  const AvatarPickerContent({
    super.key,
    required this.name,
    required this.onDone,
    this.current,
    this.onUploadPhoto,
  });

  final String name;
  final String? current;
  final ValueChanged<AvatarChoice> onDone;
  final Future<String> Function(Uint8List bytes)? onUploadPhoto;

  @override
  State<AvatarPickerContent> createState() => _AvatarPickerContentState();
}

class _AvatarPickerContentState extends State<AvatarPickerContent> {
  late String? _sel = widget.current;
  bool _uploading = false;

  Future<void> _pickPhoto(ImageSource source) async {
    final upload = widget.onUploadPhoto;
    if (upload == null) return;
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.front,
    );
    if (file == null || !mounted) return;
    setState(() => _uploading = true);
    try {
      final url = await upload(await file.readAsBytes());
      if (mounted) setState(() => _sel = url);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                PersonAvatar(name: widget.name, avatarKey: _sel, size: 56),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.avTitle(widget.name),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      Text(
                        l.avSub,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (widget.onUploadPhoto != null) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _uploading
                          ? null
                          : () => _pickPhoto(ImageSource.gallery),
                      icon: _uploading
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.photo_library_outlined),
                      label: Text(l.avPhotoGallery),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _uploading
                          ? null
                          : () => _pickPhoto(ImageSource.camera),
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: Text(l.avPhotoCamera),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                for (final k in PersonAvatars.catalog)
                  _tile(
                    selected: _sel == k,
                    label: k,
                    onTap: () => setState(() => _sel = k),
                    child: PersonAvatar(
                      name: widget.name,
                      avatarKey: k,
                      size: 64,
                    ),
                  ),
                _tile(
                  selected: _sel == null,
                  label: l.avUseInitial,
                  onTap: () => setState(() => _sel = null),
                  child: PersonAvatar(name: widget.name, size: 64),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _uploading
                  ? null
                  : () => widget.onDone(AvatarChoice(_sel)),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.terracotta,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
                shape: const StadiumBorder(),
              ),
              child: Text(l.save),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile({
    required bool selected,
    required String label,
    required VoidCallback onTap,
    required Widget child,
  }) => Semantics(
    button: true,
    selected: selected,
    label: label,
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? AppColors.terracotta : Colors.transparent,
            width: 3,
          ),
        ),
        child: FittedBox(child: child),
      ),
    ),
  );
}
