import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../services/share_inbox.dart';
import '../theme/app_theme.dart';

/// Recetas guardadas con "Guardar en PrezHome" desde TikTok/Instagram/YouTube
/// sin abrir la app. Devuelve la que se quiere importar, o null ("Luego").
Future<String?> showSavedSharesSheet(BuildContext context, List<String> items) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _SavedSharesSheet(items: items),
  );
}

class _SavedSharesSheet extends StatefulWidget {
  const _SavedSharesSheet({required this.items});
  final List<String> items;

  @override
  State<_SavedSharesSheet> createState() => _SavedSharesSheetState();
}

class _SavedSharesSheetState extends State<_SavedSharesSheet> {
  late final List<String> _items = [...widget.items];

  Future<void> _remove(String text) async {
    await removePendingShare(text);
    if (!mounted) return;
    setState(() => _items.remove(text));
    if (_items.isEmpty) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l.savedSharesTitle, style: AppTextStyles.sheetTitle),
              const SizedBox(height: 4),
              Text(context.l.savedSharesHint, style: AppTextStyles.bodyMuted),
              const SizedBox(height: 12),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [for (final t in _items) _row(t)],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.l.savedSharesLater),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String text) {
    final source = shareSourceLabel(text);
    final link = firstUrl(text) ?? text;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (source.isNotEmpty)
                  Text(source, style: AppTextStyles.bodyStrong),
                Text(
                  link,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMuted,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: context.l.remove,
            icon: Icon(Icons.close_rounded, color: AppColors.inkMuted),
            onPressed: () => _remove(text),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.terracotta,
              foregroundColor: AppColors.onTerracotta,
              shape: const StadiumBorder(),
            ),
            onPressed: () => Navigator.of(context).pop(text),
            child: Text(context.l.arImportBtn),
          ),
        ],
      ),
    );
  }
}
