import 'dart:convert';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/recipe.dart';
import 'batch_keep.dart';
import 'file_local_store.dart';

/// Un táper congelado que ya se comió y del que aún no se sabe qué tal
/// estaba.
typedef ThawPending = ({String recipeId, String name});

/// "¿Qué tal estaba?" tras comer un táper descongelado. Lo que se responde
/// queda en la receta: si no estaba bien, la próxima vez va a la nevera.
class ThawFeedback {
  static final _store = FileLocalStore(folderName: 'settings');
  static const _key = 'thaw_rating';

  static Future<List<ThawPending>> pending() async {
    try {
      final raw = await _store.read(_key);
      if (raw == null) return const [];
      return [
        for (final m in jsonDecode(raw) as List)
          (recipeId: m['r'] as String, name: m['n'] as String),
      ];
    } catch (_) {
      return const [];
    }
  }

  static Future<void> _save(List<ThawPending> list) => _store.write(
    _key,
    jsonEncode([
      for (final p in list) {'r': p.recipeId, 'n': p.name},
    ]),
  );

  /// Pregunta por esta receta (una vez; si ya se respondió antes, no).
  static Future<void> add(String recipeId, String name) async {
    final list = [...await pending()];
    final asked = await _store.read('$_key:$recipeId');
    if (asked != null || list.any((p) => p.recipeId == recipeId)) return;
    list.add((recipeId: recipeId, name: name));
    await _save(list);
  }

  static Future<void> dismiss(String recipeId) async {
    await _save([
      for (final p in await pending())
        if (p.recipeId != recipeId) p,
    ]);
  }

  /// Guarda la respuesta: [good] confirma el congelador; si no, lo que se
  /// congelaba pasa a la nevera.
  static Future<void> answer(
    SupabaseClient client,
    String recipeId, {
    required bool good,
  }) async {
    await dismiss(recipeId);
    await _store.write('$_key:$recipeId', good ? 'bien' : 'regular');
    final row = await client
        .from('recipes')
        .select('*, recipe_ingredients(name)')
        .eq('id', recipeId)
        .maybeSingle();
    if (row == null) return;
    final r = Recipe.fromMap(row);
    final parts = learnFromThaw(r, good: good);
    await client
        .from('recipes')
        .update({
          'components': parts.map((c) => c.toMap()).toList(),
          // Sin marca "se congela" que contradiga la respuesta.
          if (!good) 'freezable': false,
        })
        .eq('id', recipeId);
  }
}

/// Las partes de [r] tras la valoración: lo que iba al congelador se queda
/// ahí ([good]) o pasa a la nevera.
List<RecipeComponent> learnFromThaw(Recipe r, {required bool good}) {
  final k = r.keepPlan;
  final old = r.components;
  return [
    for (var i = 0; i < k.parts.length; i++)
      RecipeComponent(
        name: k.parts[i].name,
        proportion: old.length == k.parts.length ? old[i].proportion : 0,
        keep: k.parts[i].keep == Keep.freezer && !good
            ? Keep.fridge
            : k.parts[i].keep,
      ),
  ];
}
