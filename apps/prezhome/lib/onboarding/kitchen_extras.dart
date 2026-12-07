import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/dashboard_prefs.dart';
import '../models/nutrition_profile.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';

/// Aparatos por los que se pregunta (fuego y olla se dan por hechos).
final kitchenAppliances = [
  for (final k in Recipe.applianceLabels.keys)
    if (!DashboardPrefs.basicAppliances.contains(k)) k,
];

/// Debajo de «¿Cómo cocináis?»: tiempo entre semana y aparatos, en la misma
/// pantalla para no sumar preguntas.
class KitchenExtras extends StatelessWidget {
  const KitchenExtras({
    super.key,
    required this.cookTime,
    required this.appliances,
    required this.onCookTime,
    required this.onAppliances,
  });

  final String? cookTime;
  final Set<String> appliances;
  final ValueChanged<String> onCookTime;
  final ValueChanged<Set<String>> onAppliances;

  @override
  Widget build(BuildContext context) {
    // Sin colores propios: hereda el chipTheme de la app.
    Widget chip(String label, bool on, VoidCallback onTap) => ChoiceChip(
      label: Text(label),
      selected: on,
      onSelected: (_) => onTap(),
    );

    Widget section(String title, List<Widget> chips) => Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: chips),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        section(context.l.onbCookTimeTitle, [
          for (final k in NutritionProfile.cookTimeLabels.keys)
            chip(context.l.pwCookTime(k), cookTime == k, () => onCookTime(k)),
        ]),
        section(context.l.onbAppliancesTitle, [
          for (final k in kitchenAppliances)
            chip(context.l.appliance(k), appliances.contains(k), () {
              final next = {...appliances};
              if (!next.remove(k)) next.add(k);
              onAppliances(next);
            }),
        ]),
      ],
    );
  }
}
