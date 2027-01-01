import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/sentence_case.dart';
import 'cat_glow.dart';

/// Piezas de Ajustes: grupos con título y filas separadas por una línea, y la
/// tarjeta de tu perfil arriba del todo.

/// Un grupo de Ajustes: título pequeño en mayúsculas y una tarjeta de papel
/// con sus filas.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, this.title, required this.children});

  /// Sin título, solo la tarjeta.
  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = [
      for (var i = 0; i < children.length; i++) ...[
        if (i > 0)
          Divider(
            height: 1,
            thickness: 1,
            indent: AppColors.warm ? 14 : 66,
            endIndent: AppColors.warm ? 14 : 0,
            color: AppColors.line,
          ),
        children[i],
      ],
    ];
    return Padding(
      padding: EdgeInsets.only(bottom: AppColors.warm ? 28 : 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: AppColors.warm
                  ? const EdgeInsets.only(bottom: 10)
                  : const EdgeInsets.fromLTRB(6, 0, 6, 8),
              child: Text(
                title!.sentenceCase,
                style: AppColors.warm
                    ? AppTextStyles.headline
                    : TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkMuted,
                      ),
              ),
            ),
          Material(
            color: AppColors.card,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              side: BorderSide(
                color: AppColors.warm
                    ? AppColors.panelEdge
                    : AppColors.cardEdge.withValues(alpha: 0.6),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(children: rows),
          ),
        ],
      ),
    );
  }
}

/// Fila de Ajustes: icono en una pastilla de color, título, línea de apoyo y
/// a la derecha una flecha (o lo que se le pase).
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.iconBg,
    this.iconFg,
    this.danger = false,
    this.image,
  });

  final IconData icon;

  /// Dibujo de la fila en el estilo cálido (en vez del icono).
  final String? image;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? iconBg;
  final Color? iconFg;

  /// En rojo (borrar la cuenta).
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final fg = danger ? AppColors.expired : AppColors.ink;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        child: Row(
          children: [
            if (AppColors.warm && !AppColors.sober && !danger && image != null)
              SizedBox.square(
                dimension: 44,
                child: ExcludeSemantics(
                  child: CatGlow(
                    child: Image.asset(
                      image!,
                      fit: BoxFit.contain,
                      cacheWidth: 132,
                    ),
                  ),
                ),
              )
            else if (AppColors.warm)
              SizedBox.square(
                dimension: 44,
                child: Icon(icon, size: 24, color: fg),
              )
            else
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: danger
                      ? AppColors.expired.withValues(alpha: 0.1)
                      : iconBg ?? AppColors.cream,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: danger
                      ? AppColors.expired
                      : iconFg ?? AppColors.woodDark,
                ),
              ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppColors.warm
                        ? AppFonts.sans(fontSize: 17, color: fg)
                        : TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: fg,
                          ),
                  ),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.25,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                (onTap == null
                    ? const SizedBox.shrink()
                    : Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.inkMuted.withValues(alpha: 0.6),
                      )),
          ],
        ),
      ),
    );
  }
}

/// Bloque libre dentro de un grupo (selectores de tema, modo de uso...).
class SettingsBlock extends StatelessWidget {
  const SettingsBlock({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 16), child: child);
}

/// Tu perfil arriba de Ajustes: inicial en un círculo terracota, tu nombre
/// en serif y el correo con el que entras.
class SettingsProfileCard extends StatelessWidget {
  const SettingsProfileCard({
    super.key,
    required this.name,
    required this.email,
    required this.onEdit,
    required this.editLabel,
  });

  final String name;
  final String? email;
  final VoidCallback onEdit;
  final String editLabel;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty
        ? '?'
        : name.trim().characters.first.toUpperCase();
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Material(
        color: AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(
            color: AppColors.warm
                ? AppColors.panelEdge
                : AppColors.cardEdge.withValues(alpha: 0.6),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onEdit,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.terracotta,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    initial,
                    style: AppFonts.serif(
                      fontSize: 28,
                      color: AppColors.onTerracotta,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.serif(
                          fontSize: 22,
                          color: AppColors.ink,
                        ),
                      ),
                      if (email != null && email!.isNotEmpty)
                        Text(
                          email!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkMuted,
                          ),
                        ),
                    ],
                  ),
                ),
                Tooltip(
                  message: editLabel,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.cream,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
