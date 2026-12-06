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

/// Dibujo del pasillo (estilo Cocina cálida); null en los que creó el hogar.
String? aisleImage(String name) {
  final f = switch (normalizeCategoryText(name)) {
    'frutas y verduras' => 'frutas_verduras',
    'carnes y pescados' => 'carnes_pescados',
    'lacteos' => 'lacteos',
    'platos preparados' => 'preparados',
    'panaderia' => 'panaderia',
    'congelados' => 'congelados',
    'conservas' => 'conservas',
    'pastas y cereales' => 'pastas_cereales',
    'dulces y snacks' => 'dulces_snacks',
    'bebidas' => 'bebidas',
    'higiene' => 'higiene',
    'limpieza y hogar' => 'limpieza_hogar',
    'condimentos' => 'condimentos',
    _ => null,
  };
  return f == null ? null : 'assets/images/pas_$f.png';
}
