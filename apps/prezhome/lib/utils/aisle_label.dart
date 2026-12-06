import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';
import 'shopping_categories.dart';

/// Nombre de un pasillo en el idioma de la app. Los pasillos por defecto se
/// guardan en español; los que creó el hogar se muestran tal cual.
String aisleLabel(BuildContext context, String name) {
  final l = context.l;
  return switch (normalizeCategoryText(name)) {
    'frutas y verduras' => l.aisleFruitVeg,
    'carnes y pescados' => l.aisleMeatFish,
    'lacteos' => l.aisleDairy,
    'platos preparados' => l.aisleReady,
    'panaderia' => l.aisleBakery,
    'congelados' => l.aisleFrozen,
    'conservas' => l.aisleTins,
    'pastas y cereales' => l.aislePastaCereal,
    'dulces y snacks' => l.aisleSweets,
    'bebidas' => l.aisleDrinks,
    'higiene' => l.aisleHygiene,
    'limpieza y hogar' => l.aisleCleaning,
    'condimentos' => l.aisleSpices,
    'sin categorizar' => l.aisleOther,
    _ => name,
  };
}
