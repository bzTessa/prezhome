import 'home_person.dart';

/// Aviso de «Ojo a su edad». Sale mientras la edad está en
/// [fromMonths, untilMonths). Guía general de la AEP y la AESAN: la app no da
/// consejo médico y siempre remite a su pediatra.
enum PequesRule {
  milkOnly(0, 6),
  honey(0, 12),
  saltSugar(0, 12),
  cowMilk(0, 12),
  leafy(0, 12),
  bigFish(0, 36),
  bigFishLimit(36, 144),
  nuts(0, 60),
  roundFood(0, 60);

  const PequesRule(this.fromMonths, this.untilMonths);
  final int fromMonths;
  final int untilMonths;
}

/// Grupo de la lista de alimentos nuevos.
enum FoodGroup { allergen, veg, fruit, more }

/// Alimentos para ir probando (id estable, se guarda en `tried_foods`).
const pequesFoods = <String, FoodGroup>{
  'egg': FoodGroup.allergen,
  'fish': FoodGroup.allergen,
  'gluten': FoodGroup.allergen,
  'dairy': FoodGroup.allergen,
  'peanut': FoodGroup.allergen,
  'nuts': FoodGroup.allergen,
  'soy': FoodGroup.allergen,
  'sesame': FoodGroup.allergen,
  'zucchini': FoodGroup.veg,
  'carrot': FoodGroup.veg,
  'pumpkin': FoodGroup.veg,
  'broccoli': FoodGroup.veg,
  'potato': FoodGroup.veg,
  'greenBeans': FoodGroup.veg,
  'banana': FoodGroup.fruit,
  'pear': FoodGroup.fruit,
  'apple': FoodGroup.fruit,
  'avocado': FoodGroup.fruit,
  'orange': FoodGroup.fruit,
  'strawberry': FoodGroup.fruit,
  'chicken': FoodGroup.more,
  'beef': FoodGroup.more,
  'lentils': FoodGroup.more,
  'chickpeas': FoodGroup.more,
  'rice': FoodGroup.more,
  'oats': FoodGroup.more,
};

/// Cosas del bebé que se reponen (id para el texto de cada idioma).
const pequesBabyItems = ['diapers', 'wipes', 'formula', 'diaperCream'];

/// Lógica PURA de lo que se enseña a cada peque según su edad.
class PequesGuide {
  const PequesGuide._();

  /// Meses para decidir. Sin fecha, una edad típica del grupo.
  static int monthsFor(HomePerson p, DateTime today) =>
      p.monthsOn(today) ??
      switch (p.group) {
        AgeGroup.baby => 12,
        AgeGroup.child => 72,
        AgeGroup.teen => 180,
        AgeGroup.adult => 360,
      };

  static List<PequesRule> rulesFor(HomePerson p, DateTime today) {
    final m = monthsFor(p, today);
    // Sin fecha no se sabe si ya tiene 6 meses o 1 año: mejor de más.
    final unknownBaby = p.birthDate == null && p.group == AgeGroup.baby;
    return [
      for (final r in PequesRule.values)
        if (unknownBaby
            ? r.fromMonths == 0 && r != PequesRule.milkOnly
            : m >= r.fromMonths && m < r.untilMonths)
          r,
    ];
  }

  /// La lista de alimentos nuevos, hasta los 3 años.
  static bool showsFoods(HomePerson p, DateTime today) =>
      p.groupOn(today) == AgeGroup.baby;

  /// Pañales y compañía, hasta los 3 años.
  static bool showsBabyItems(HomePerson p, DateTime today) =>
      p.groupOn(today) == AgeGroup.baby;

  /// Peques de la casa (bebés, niños y adolescentes), en el orden en que se
  /// apuntaron.
  static List<HomePerson> kidsOf(List<HomePerson> people, DateTime today) => [
    for (final p in people)
      if (p.isMinorOn(today)) p,
  ];

  /// Probados, sin ids que ya no existan.
  static int triedCount(Map<String, String> tried) =>
      tried.keys.where(pequesFoods.containsKey).length;
}
