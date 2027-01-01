import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'add_recipe_screen.dart';
import 'discover_recipes_screen.dart';
import 'services/recipe_share.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'l10n/l10n.dart';
import 'widgets/cat_glow.dart';

/// Hoja para elegir cómo añadir una receta: pegar el enlace de un vídeo,
/// escribir el nombre (se completa sola), ideas, a mano o con un código.
class AddRecipeChooser extends StatelessWidget {
  const AddRecipeChooser({super.key});

  /// Devuelve true si se creó/guardó alguna receta (para recargar la lista).
  static Future<bool?> show(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (_) => const AddRecipeChooser(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CatGlow(
                  child: Image.asset(
                    'assets/images/vacio_recetas.png',
                    width: 52,
                    height: 52,
                    cacheWidth: 156,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    context.l.arcTitle,
                    style: AppTextStyles.sheetTitle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _option(
              context,
              icon: Icons.link_rounded,
              tileBg: AppColors.terracottaBg,
              iconColor: AppColors.terracottaText,
              title: context.l.arcLinkTitle,
              subtitle: context.l.arcLinkSub,
              onTap: () async {
                final r = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => const AddRecipeScreen(startWithLink: true),
                  ),
                );
                if (context.mounted) Navigator.of(context).pop(r);
              },
            ),
            _option(
              context,
              icon: Icons.edit_rounded,
              tileBg: AppColors.peachBg,
              iconColor: AppColors.peach,
              title: context.l.arcNameTitle,
              subtitle: context.l.arcNameSub,
              onTap: () async {
                final r = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => const AddRecipeScreen(startWithAI: true),
                  ),
                );
                if (context.mounted) Navigator.of(context).pop(r);
              },
            ),
            _option(
              context,
              icon: Icons.storefront_outlined,
              tileBg: AppColors.sageBg,
              iconColor: AppColors.sage,
              title: context.l.arcIdeasTitle,
              subtitle: context.l.arcIdeasSub,
              onTap: () async {
                final r = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => const DiscoverRecipesScreen(),
                  ),
                );
                if (context.mounted) Navigator.of(context).pop(r);
              },
            ),
            _option(
              context,
              icon: Icons.edit_note,
              tileBg: AppColors.frostBg,
              iconColor: AppColors.frost,
              title: context.l.arcManualTitle,
              subtitle: context.l.arcManualSub,
              onTap: () async {
                final r = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(builder: (_) => const AddRecipeScreen()),
                );
                if (context.mounted) Navigator.of(context).pop(r);
              },
            ),
            _option(
              context,
              icon: Icons.qr_code_2_rounded,
              tileBg: AppColors.lilacBg,
              iconColor: AppColors.lilac,
              title: context.l.arcCodeTitle,
              subtitle: context.l.arcCodeSub,
              onTap: () async {
                final r = await _importWithCode(context);
                if (context.mounted && r) Navigator.of(context).pop(true);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Pide el código, enseña la receta y la guarda en tu hogar.
  Future<bool> _importWithCode(BuildContext context) async {
    final l = context.l;
    final controller = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: Text(l.arcCodeDialog),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(hintText: 'ABCD-EFGH'),
          onSubmitted: (v) => Navigator.of(ctx).pop(v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text),
            child: Text(l.search),
          ),
        ],
      ),
    );
    // Sin dispose(): el diálogo aún usa el controlador mientras se cierra.
    if (code == null || code.trim().isEmpty || !context.mounted) return false;

    final client = Supabase.instance.client;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final share = RecipeShare(client);
      final shared = await share.fetch(code);
      if (shared == null) {
        messenger.showSnackBar(SnackBar(content: Text(l.arcNoCode)));
        return false;
      }
      if (!context.mounted) return false;
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(shared['title'] as String? ?? l.recipe),
          content: Text(
            l.arcIngredientsAsk((shared['ingredients'] as List?)?.length ?? 0),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l.save),
            ),
          ],
        ),
      );
      if (ok != true) return false;
      final profile = await client
          .from('profiles')
          .select('home_id')
          .eq('id', client.auth.currentUser!.id)
          .single();
      await share.import(shared, profile['home_id'] as String);
      messenger.showSnackBar(SnackBar(content: Text(l.arcSaved)));
      return true;
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(friendlyError(e)),
          backgroundColor: AppColors.expired,
        ),
      );
      return false;
    }
  }

  Widget _option(
    BuildContext context, {
    required IconData icon,
    required Color tileBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: tileBg,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.cardEdge),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppColors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }
}
