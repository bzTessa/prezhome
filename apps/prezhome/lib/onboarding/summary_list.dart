import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/country.dart';
import '../models/home_person.dart';
import '../models/onboarding_answers.dart';
import '../models/supermarket.dart';
import '../services/home_country.dart';
import '../theme/app_theme.dart';
import '../widgets/animations/press_scale.dart';

/// Una línea del resumen «Así queda tu hogar». [page] es la pregunta que
/// la cambia.
class SummaryRow {
  const SummaryRow({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.page,
  });

  final String image;
  final String title;
  final String subtitle;
  final int page;
}

/// «a, b y c» en el idioma de la app. Con [lower], en minúscula todo menos
/// el primero («Horno y microondas»; no para nombres como «Mercadona»).
String joinList(AppLocalizations l, List<String> raw, {bool lower = false}) {
  final items = [
    for (final (i, x) in raw.indexed)
      lower && i > 0 && x.isNotEmpty ? x[0].toLowerCase() + x.substring(1) : x,
  ];
  if (items.length <= 1) return items.join();
  return l.listAnd(items.sublist(0, items.length - 1).join(', '), items.last);
}

String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

/// «Tú, Ana (6 años) y Lucía (9 meses)».
String peopleLine(BuildContext context, List<HomePerson> members) {
  final today = DateTime.now();
  final names = [
    for (final (i, m) in members.indexed)
      () {
        final name = i == 0 ? context.l.onbMe : m.name;
        final months = m.monthsOn(today);
        if (months == null) return name;
        final age = months < 24
            ? context.l.ageMonths(months)
            : context.l.ageYears(months ~/ 12);
        return '$name ($age)';
      }(),
  ];
  return joinList(context.l, names);
}

List<SummaryRow> summaryRows(BuildContext context, OnboardingAnswers a) {
  final l = context.l;
  final kitchen = [
    if (a.cooking != null) l.cookingLabel(a.cooking!.id),
    if (a.cookTime != null) l.pwCookTime(a.cookTime!),
  ];
  final appliances = [
    for (final k in a.appliances ?? const <String>{}) l.appliance(k),
  ];
  final food = [
    for (final x in a.allergies) _cap(l.pwAllergy(x.replaceAll(' ', ''))),
    if (a.diet == 'vegana') l.onbFoodVegan,
    if (a.diet == 'vegetariana') l.onbFoodVeg,
  ];
  final stores = [for (final k in a.supermarkets) ?Supermarket.byKey(k)?.label];
  final country = Country.of(a.countryCode ?? HomeCountry.current.value.code);
  return [
    SummaryRow(
      image: 'assets/images/onb_personas.png',
      // Si dijo que hay mascotas, que el resumen también lo cuente.
      title: [l.onbPeopleCount(a.people), if (a.pets) l.xtPets].join(' · '),
      subtitle: a.members.length < 2 ? '' : peopleLine(context, a.members),
      page: 1,
    ),
    SummaryRow(
      image: 'assets/images/onb_cabeza.png',
      title: a.goals.isEmpty
          ? l.onbSumGoalsNone
          : joinList(l, [
              // En el orden de la pregunta, no en el que se tocaron.
              for (final g in HomeGoal.values)
                if (a.goals.contains(g)) l.goalLabel(g.id),
            ], lower: true),
      subtitle: l.onbSumGoalsSub,
      page: 2,
    ),
    SummaryRow(
      image: 'assets/images/cat_rapidas.png',
      title: kitchen.join(' · '),
      subtitle: appliances.isEmpty
          ? l.onbSumBasicKitchen
          : joinList(l, appliances, lower: true),
      page: 3,
    ),
    SummaryRow(
      image: 'assets/images/peq_ojo.png',
      title: food.isEmpty ? l.onbFoodNone : joinList(l, food, lower: true),
      subtitle: l.onbSumFoodSub,
      page: 4,
    ),
    SummaryRow(
      image: 'assets/images/onb_compra.png',
      title: stores.isEmpty ? l.onbSumNoStores : joinList(l, stores),
      subtitle: country.name,
      page: 5,
    ),
  ];
}

/// Lista de papel del resumen: cada fila lleva a su pregunta.
class SummaryList extends StatelessWidget {
  const SummaryList({super.key, required this.rows, required this.onTap});

  final List<SummaryRow> rows;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.panelEdge),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Column(
        children: [
          for (final (i, r) in rows.indexed) ...[
            if (i > 0) Divider(height: 1, color: AppColors.line),
            PressScale(
              onTap: () => onTap(r.page),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    Image.asset(
                      r.image,
                      width: 44,
                      height: 44,
                      cacheWidth: 132,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.title,
                            style: AppTextStyles.bodyStrong.copyWith(
                              fontSize: 15,
                            ),
                          ),
                          if (r.subtitle.isNotEmpty)
                            Text(r.subtitle, style: AppTextStyles.bodyMuted),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.inkMuted,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
