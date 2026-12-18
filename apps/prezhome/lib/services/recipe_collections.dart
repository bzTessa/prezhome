import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/recipe_sections.dart';

/// Colecciones de recetas del hogar y orden de las secciones del recetario
/// (migración 0112: `recipe_collections`, `recipe_collection_items`,
/// `recipe_sections`). Todo es del hogar: lo ve y lo cambia toda la casa.
class RecipeCollectionsService {
  RecipeCollectionsService([SupabaseClient? client])
    : _client = client ?? Supabase.instance.client;
  final SupabaseClient _client;

  /// Colecciones con sus recetas (las añadidas hace menos, primero).
  Future<List<RecipeCollection>> list() async {
    final cols = await _client
        .from('recipe_collections')
        .select('id, name, created_at')
        .order('created_at', ascending: true);
    final items = await _client
        .from('recipe_collection_items')
        .select('collection_id, recipe_id, added_at')
        .order('added_at', ascending: false);
    final byCol = <String, List<String>>{};
    for (final i in items as List) {
      (byCol[i['collection_id'] as String] ??= []).add(
        i['recipe_id'] as String,
      );
    }
    return [
      for (final c in cols as List)
        RecipeCollection(
          id: c['id'] as String,
          name: (c['name'] ?? '').toString(),
          createdAt: DateTime.tryParse('${c['created_at']}'),
          recipeIds: byCol[c['id']] ?? const [],
        ),
    ];
  }

  /// Orden y visibilidad guardados de cada sección.
  Future<Map<String, RecipeSectionPref>> prefs() async {
    final rows = await _client
        .from('recipe_sections')
        .select('section_key, position, hidden');
    return {
      for (final r in rows as List)
        r['section_key'] as String: RecipeSectionPref(
          position: (r['position'] as num?)?.toInt() ?? 0,
          hidden: r['hidden'] as bool? ?? false,
        ),
    };
  }

  /// Crea una colección (con recetas si se dan) y devuelve su id.
  Future<String> create(
    String homeId,
    String name, {
    Iterable<String> recipeIds = const [],
  }) async {
    final row = await _client
        .from('recipe_collections')
        .insert({'home_id': homeId, 'name': name.trim()})
        .select('id')
        .single();
    final id = row['id'] as String;
    if (recipeIds.isNotEmpty) await add(homeId, id, recipeIds);
    return id;
  }

  Future<void> rename(String id, String name) => _client
      .from('recipe_collections')
      .update({'name': name.trim()})
      .eq('id', id);

  /// Borra la colección (las recetas se quedan, solo se quita la sección).
  Future<void> delete(String id) async {
    await _client.from('recipe_collections').delete().eq('id', id);
    await _client.from('recipe_sections').delete().eq('section_key', 'col:$id');
  }

  Future<void> add(
    String homeId,
    String collectionId,
    Iterable<String> recipeIds,
  ) => _client
      .from('recipe_collection_items')
      .upsert(
        [
          for (final r in recipeIds)
            {'collection_id': collectionId, 'recipe_id': r, 'home_id': homeId},
        ],
        onConflict: 'collection_id,recipe_id',
        ignoreDuplicates: true,
      );

  Future<void> remove(String collectionId, Iterable<String> recipeIds) =>
      _client
          .from('recipe_collection_items')
          .delete()
          .eq('collection_id', collectionId)
          .inFilter('recipe_id', recipeIds.toList());

  /// Guarda el orden completo y qué secciones están ocultas.
  Future<void> saveLayout(
    String homeId,
    List<({String key, bool hidden})> sections,
  ) => _client.from('recipe_sections').upsert([
    for (var i = 0; i < sections.length; i++)
      {
        'home_id': homeId,
        'section_key': sections[i].key,
        'position': i,
        'hidden': sections[i].hidden,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
  ], onConflict: 'home_id,section_key');

  /// Oculta una sección sin tocar el resto del orden, o descarta una
  /// sugerencia de colección (`suggest:<clave>`) para no volver a proponerla.
  Future<void> hide(String homeId, String key, {int position = 0}) =>
      _client.from('recipe_sections').upsert({
        'home_id': homeId,
        'section_key': key,
        'position': position,
        'hidden': true,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }, onConflict: 'home_id,section_key');
}
