import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/recipe.dart';
import '../services/recipe_collections.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';
import '../utils/recipe_sections.dart';
import 'recipe_image.dart';

/// Nombre de una sección del recetario tal como se enseña.
String recipeSectionTitle(BuildContext context, RecipeSection s) =>
    switch (s.kind) {
      RecipeSectionKind.own => s.collection?.name ?? '',
      RecipeSectionKind.auto => context.l.recAutoName(s.id),
      RecipeSectionKind.usual => context.l.recUsual,
      RecipeSectionKind.meal =>
        s.id == 'other'
            ? context.l.recOther
            : s.id == 'freezer'
            ? context.l.frzRecipesSection
            : context.l.mealType(s.id),
    };

/// Pide el nombre de una sección (nueva o al renombrar). Null si se cancela.
/// El diálogo es dueño de su controlador: se libera al cerrarse.
Future<String?> askSectionName(BuildContext context, {String? initial}) =>
    showDialog<String>(
      context: context,
      builder: (_) => _SectionNameDialog(initial: initial),
    );

class _SectionNameDialog extends StatefulWidget {
  const _SectionNameDialog({this.initial});
  final String? initial;

  @override
  State<_SectionNameDialog> createState() => _SectionNameDialogState();
}

class _SectionNameDialogState extends State<_SectionNameDialog> {
  late final _ctrl = TextEditingController(text: widget.initial ?? '');

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _ctrl.text.trim();
    if (name.isEmpty) return;
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cream,
      title: Text(
        widget.initial == null
            ? context.l.recNewSection
            : context.l.recSecRename,
      ),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        maxLength: 60,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          labelText: context.l.recSectionName,
          hintText: context.l.recSectionNameHint,
        ),
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l.cancel),
        ),
        FilledButton(
          onPressed: _ctrl.text.trim().isEmpty ? null : _submit,
          child: Text(context.l.save),
        ),
      ],
    );
  }
}

void _showError(BuildContext context, Object e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(friendlyError(e, context.l.couldNotUpdate)),
      backgroundColor: AppColors.expired,
    ),
  );
}

/// Hoja "Guardar en…": marca en qué secciones propias está [recipe] (puede
/// estar en varias) y permite crear una nueva. Dice también en qué secciones
/// automáticas sale ya sola. Devuelve true si cambió algo.
Future<bool> showSaveToCollections(
  BuildContext context, {
  required Recipe recipe,
  List<RecipeCollection>? collections,
}) async {
  List<RecipeCollection> cols;
  try {
    cols = collections ?? await RecipeCollectionsService().list();
  } catch (e) {
    if (context.mounted) _showError(context, e);
    return false;
  }
  if (!context.mounted) return false;
  final changed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _SaveToSheet(recipe: recipe, collections: cols),
  );
  return changed ?? false;
}

class _SaveToSheet extends StatefulWidget {
  const _SaveToSheet({required this.recipe, required this.collections});
  final Recipe recipe;
  final List<RecipeCollection> collections;

  @override
  State<_SaveToSheet> createState() => _SaveToSheetState();
}

class _SaveToSheetState extends State<_SaveToSheet> {
  late final _service = RecipeCollectionsService();
  late List<RecipeCollection> _cols = [...widget.collections];
  late final Set<String> _in = {
    for (final c in widget.collections)
      if (c.recipeIds.contains(widget.recipe.id)) c.id,
  };
  bool _changed = false;
  final Set<String> _busy = {};

  Future<void> _toggle(RecipeCollection c) async {
    if (_busy.contains(c.id)) return;
    HapticFeedback.selectionClick();
    final adding = !_in.contains(c.id);
    setState(() {
      _busy.add(c.id);
      adding ? _in.add(c.id) : _in.remove(c.id);
    });
    try {
      if (adding) {
        await _service.add(widget.recipe.homeId, c.id, [widget.recipe.id]);
      } else {
        await _service.remove(c.id, [widget.recipe.id]);
      }
      _changed = true;
    } catch (e) {
      if (!mounted) return;
      setState(() => adding ? _in.remove(c.id) : _in.add(c.id));
      _showError(context, e);
    } finally {
      if (mounted) setState(() => _busy.remove(c.id));
    }
  }

  Future<void> _create() async {
    final name = await askSectionName(context);
    if (name == null || !mounted) return;
    try {
      final id = await _service.create(
        widget.recipe.homeId,
        name,
        recipeIds: [widget.recipe.id],
      );
      _changed = true;
      if (!mounted) return;
      setState(() {
        _cols = [
          ..._cols,
          RecipeCollection(
            id: id,
            name: name,
            recipeIds: [widget.recipe.id],
            createdAt: DateTime.now(),
          ),
        ];
        _in.add(id);
      });
    } catch (e) {
      if (mounted) _showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final autos = autoGroupsOf(widget.recipe).map(context.l.recAutoName);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Text(context.l.recSaveIn, style: AppTextStyles.sheetTitle),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 10),
              child: Text(
                _cols.isEmpty
                    ? context.l.recSaveInNone
                    : context.l.recSaveInHint,
                style: AppTextStyles.bodyMuted,
              ),
            ),
            if (_cols.isNotEmpty)
              Flexible(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: _cols.length,
                    separatorBuilder: (_, _) =>
                        Divider(height: 1, color: AppColors.line),
                    itemBuilder: (_, i) {
                      final c = _cols[i];
                      final on = _in.contains(c.id);
                      final others = c.recipeIds
                          .where((id) => id != widget.recipe.id)
                          .length;
                      return CheckboxListTile(
                        value: on,
                        onChanged: (_) => _toggle(c),
                        activeColor: AppColors.terracotta,
                        title: Text(c.name, style: AppTextStyles.bodyStrong),
                        subtitle: Text(
                          context.l.recSecOwnSub(others + (on ? 1 : 0)),
                          style: AppTextStyles.labelMuted,
                        ),
                      );
                    },
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _create,
                      icon: const Icon(Icons.add_rounded),
                      label: Text(context.l.recNewSection),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(_changed),
                      child: Text(context.l.recDone),
                    ),
                  ),
                ],
              ),
            ),
            if (autos.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                child: Text(
                  context.l.recAlsoAuto(autos.join(', ')),
                  style: AppTextStyles.labelMuted,
                ),
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

/// Elegir varias recetas para meterlas en una colección de golpe (o sacarlas).
class PickRecipesScreen extends StatefulWidget {
  const PickRecipesScreen({
    super.key,
    required this.collection,
    required this.recipes,
  });

  final RecipeCollection collection;
  final List<Recipe> recipes;

  @override
  State<PickRecipesScreen> createState() => _PickRecipesScreenState();
}

class _PickRecipesScreenState extends State<PickRecipesScreen> {
  late final Set<String> _before = widget.collection.recipeIds.toSet();
  late final Set<String> _picked = {..._before};
  // Las que ya están, arriba; luego en el orden del recetario. Fijo al abrir
  // para que la lista no salte al marcar.
  late final List<Recipe> _list = [
    ...widget.recipes.where((r) => _before.contains(r.id)),
    ...widget.recipes.where((r) => !_before.contains(r.id)),
  ];
  bool _saving = false;

  int get _changes =>
      _picked.difference(_before).length + _before.difference(_picked).length;

  Future<void> _save() async {
    setState(() => _saving = true);
    final service = RecipeCollectionsService();
    try {
      final add = _picked.difference(_before);
      final remove = _before.difference(_picked);
      if (add.isNotEmpty) {
        await service.add(
          widget.recipes.first.homeId,
          widget.collection.id,
          add,
        );
      }
      if (remove.isNotEmpty) await service.remove(widget.collection.id, remove);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      _showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final changes = _changes;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        elevation: 0,
        title: Text(
          context.l.recPickTitle(widget.collection.name),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 120),
        itemCount: _list.length,
        itemBuilder: (_, i) {
          final r = _list[i];
          final on = _picked.contains(r.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: CheckboxListTile(
                value: on,
                activeColor: AppColors.terracotta,
                onChanged: (_) => setState(
                  () => on ? _picked.remove(r.id) : _picked.add(r.id),
                ),
                secondary: RecipeImage(
                  recipe: r,
                  width: 52,
                  height: 52,
                  radius: 12,
                  cacheWidth: RecipeImage.thumbCacheWidth,
                ),
                title: Text(
                  r.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyStrong,
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: changes == 0
          ? null
          : FloatingActionButton.extended(
              heroTag: 'fab-pick-recipes',
              onPressed: _saving ? null : _save,
              backgroundColor: AppColors.terracotta,
              foregroundColor: AppColors.onTerracotta,
              label: Text(
                context.l.recPickSave(_picked.length),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
    );
  }
}

/// "Organizar recetario": orden de todas las secciones (arrastrando), cuáles
/// se ven y crear una nueva. Se guarda para toda la casa al salir.
class OrganizeRecipeSectionsScreen extends StatefulWidget {
  const OrganizeRecipeSectionsScreen({
    super.key,
    required this.sections,
    required this.homeId,
  });

  final List<RecipeSection> sections;
  final String homeId;

  @override
  State<OrganizeRecipeSectionsScreen> createState() =>
      _OrganizeRecipeSectionsScreenState();
}

class _OrganizeRecipeSectionsScreenState
    extends State<OrganizeRecipeSectionsScreen> {
  late final List<RecipeSection> _items = [...widget.sections];
  bool _dirty = false;
  bool _closing = false;

  Future<void> _close() async {
    if (_closing) return;
    _closing = true;
    final nav = Navigator.of(context);
    try {
      if (_dirty) {
        await RecipeCollectionsService().saveLayout(widget.homeId, [
          for (final s in _items) (key: s.key, hidden: s.hidden),
        ]);
      }
      nav.pop(_dirty);
    } catch (e) {
      _closing = false;
      if (mounted) _showError(context, e);
    }
  }

  Future<void> _newSection() async {
    final name = await askSectionName(context);
    if (name == null || !mounted) return;
    try {
      final id = await RecipeCollectionsService().create(widget.homeId, name);
      if (!mounted) return;
      setState(() {
        _dirty = true;
        _items.insert(
          0,
          RecipeSection(
            key: 'col:$id',
            kind: RecipeSectionKind.own,
            recipes: const [],
            collection: RecipeCollection(id: id, name: name),
          ),
        );
      });
    } catch (e) {
      if (mounted) _showError(context, e);
    }
  }

  String _subtitle(RecipeSection s) {
    if (s.kind == RecipeSectionKind.own) {
      return context.l.recSecOwnSub(s.recipes.length);
    }
    final g = s.kind == RecipeSectionKind.auto ? autoGroupByKey(s.id) : null;
    if (g != null && !g.inSeason(DateTime.now())) {
      return context.l.recSecOutOfSeason;
    }
    return context.l.recSecAutoSub(s.recipes.length);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          backgroundColor: AppColors.cream,
          elevation: 0,
          leading: BackButton(onPressed: _close),
          title: Text(
            context.l.recOrganizeTitle,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: ReorderableListView.builder(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 40),
          buildDefaultDragHandles: false,
          header: Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
            child: Text(
              context.l.recOrganizeHint,
              style: AppTextStyles.bodyMuted,
            ),
          ),
          footer: Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.icon(
                  onPressed: _newSection,
                  icon: const Icon(Icons.add_rounded),
                  label: Text(context.l.recNewSection),
                ),
                const SizedBox(height: 14),
                Text(
                  context.l.recOrganizeAutoHint,
                  style: AppTextStyles.labelMuted,
                ),
              ],
            ),
          ),
          itemCount: _items.length,
          onReorder: (from, to) => setState(() {
            if (to > from) to -= 1;
            _items.insert(to, _items.removeAt(from));
            _dirty = true;
          }),
          itemBuilder: (_, i) {
            final s = _items[i];
            return Padding(
              key: ValueKey(s.key),
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                child: Opacity(
                  opacity: s.hidden ? 0.55 : 1,
                  child: ListTile(
                    contentPadding: const EdgeInsets.only(left: 4, right: 8),
                    leading: ReorderableDragStartListener(
                      index: i,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(
                          Icons.drag_indicator_rounded,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ),
                    title: Text(
                      recipeSectionTitle(context, s),
                      style: AppTextStyles.bodyStrong,
                    ),
                    subtitle: Text(
                      _subtitle(s),
                      style: AppTextStyles.labelMuted,
                    ),
                    trailing: IconButton(
                      tooltip: s.hidden
                          ? context.l.recShowSection
                          : context.l.recHideSection,
                      icon: Icon(
                        s.hidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: s.hidden
                            ? AppColors.inkMuted
                            : AppColors.woodDark,
                      ),
                      onPressed: () => setState(() {
                        _items[i] = s.copyWith(hidden: !s.hidden);
                        _dirty = true;
                      }),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
