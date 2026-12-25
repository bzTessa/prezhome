import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/inventory_item.dart';
import '../models/recipe.dart';
import '../services/cook_pantry_memory.dart';
import '../services/pantry_usage.dart';
import '../theme/app_theme.dart';
import '../utils/measure_format.dart';
import '../utils/shopping_display.dart';
import 'miau_character.dart';
import 'tactile_button.dart';

/// Elección de la usuaria tras terminar de cocinar un plato.
class PostCookChoice {
  const PostCookChoice({
    required this.deductPantry,
    this.rows = const [],
    required this.fridgeServings,
    required this.freezerServings,
    this.logToDiary = false,
  });

  final bool deductPantry;

  /// Lo que quedó en la lista de la despensa (marcado o no) tras tocarla.
  final List<CookPantryRow> rows;

  /// Lo que hay que descontar.
  List<PantryUse> get uses => deductPantry
      ? [
          for (final r in rows)
            if (r.on && r.use.used > 0) r.use,
        ]
      : const [];

  final int fridgeServings;
  final int freezerServings;

  /// Apuntar una ración en el diario de calorías de quien cocina.
  final bool logToDiary;

  bool get hasAction =>
      deductPantry || fridgeServings > 0 || freezerServings > 0 || logToDiary;
}

/// Hoja modal tras cocinar: propone descontar ingredientes usados de En casa y
/// repartir sobras entre Nevera (táper) y Congelador.
Future<PostCookChoice?> showPostCookSheet(
  BuildContext context, {
  required Recipe recipe,
  required int servingsCooked,
  required List<CookPantryRow> rows,
  List<InventoryItem> pantry = const [],
  int? diaryKcal,
  bool alreadyDeducted = false,
}) {
  return showModalBottomSheet<PostCookChoice>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => PostCookSheetContent(
      recipe: recipe,
      servingsCooked: servingsCooked,
      rows: rows,
      pantry: pantry,
      diaryKcal: diaryKcal,
      alreadyDeducted: alreadyDeducted,
      onDone: (choice) => Navigator.of(ctx).pop(choice),
    ),
  );
}

/// Contenido del cierre post-cocina, reutilizable en tests sin modal.
class PostCookSheetContent extends StatefulWidget {
  const PostCookSheetContent({
    super.key,
    required this.recipe,
    required this.servingsCooked,
    required this.rows,
    required this.onDone,
    this.pantry = const [],
    this.diaryKcal,
    this.alreadyDeducted = false,
  });

  /// El plan ya lo descontó de En casa al pasar su hora: no se repite salvo
  /// que se active a mano.
  final bool alreadyDeducted;

  /// Calorías de una ración, si quien cocina lleva el diario. Con null no se
  /// ofrece apuntarlo.
  final int? diaryKcal;

  final Recipe recipe;
  final int servingsCooked;

  /// Lo que sale de la despensa (con lo aprendido ya aplicado).
  final List<CookPantryRow> rows;

  /// La despensa, para añadir a mano lo que la receta no encontró.
  final List<InventoryItem> pantry;
  final ValueChanged<PostCookChoice?> onDone;

  @override
  State<PostCookSheetContent> createState() => _PostCookSheetContentState();
}

class _PostCookSheetContentState extends State<PostCookSheetContent> {
  static const int _maxServings = 20;
  late final List<CookPantryRow> _rows = [...widget.rows];
  late bool _deduct = widget.rows.isNotEmpty && !widget.alreadyDeducted;
  bool _edited = false;
  int _fridge = 0;
  int _freezer = 0;
  bool _diary = false;

  bool get _hasEffectiveDeduct => _deduct && _rows.any((r) => r.on);

  /// Lo de la despensa que se puede añadir a mano (no está ya en la lista).
  List<InventoryItem> get _addable {
    final inList = {for (final r in _rows) r.use.item.id};
    return [
      for (final p in widget.pantry)
        if (!inList.contains(p.id) &&
            p.itemType != 'hogar' &&
            p.kind == 'ingredient' &&
            p.quantity > 0)
          p,
    ];
  }

  void _stepRow(int i, bool up) {
    final r = _rows[i];
    final next = cookUsedNext(r.use.used, r.use.unitOut, up: up);
    final max = cookPantryAvailable(r.use);
    final value = next.clamp(0.0, max).toDouble();
    if (value == r.use.used && r.on) return;
    HapticFeedback.selectionClick();
    setState(() {
      _rows[i] = value <= 0
          ? r.copyWith(on: false)
          : r.copyWith(used: value, on: true);
      _edited = true;
    });
  }

  Future<void> _addFromPantry() async {
    final item = await _pickPantryItem(context, _addable);
    if (item == null || !mounted) return;
    final first = cookUsedNext(0, item.unit, up: true);
    setState(() {
      _rows.add(
        CookPantryRow(
          PantryUse(item, first.clamp(0.0, item.quantity).toDouble()),
          added: true,
        ),
      );
      _deduct = true;
      _edited = true;
    });
  }

  bool get _hasEffectiveDiary => _diary && widget.diaryKcal != null;
  bool get _hasAction =>
      _hasEffectiveDeduct || _fridge > 0 || _freezer > 0 || _hasEffectiveDiary;

  void _stepFridge(int delta) {
    final next = (_fridge + delta).clamp(0, _maxServings);
    if (next == _fridge) return;
    HapticFeedback.selectionClick();
    setState(() => _fridge = next);
  }

  void _stepFreezer(int delta) {
    final next = (_freezer + delta).clamp(0, _maxServings);
    if (next == _freezer) return;
    HapticFeedback.selectionClick();
    setState(() => _freezer = next);
  }

  void _submit() {
    // «Listo» sin nada que hacer también confirma que se cocinó (el plan la
    // da por hecha); solo «Ahora no» deja la elección en blanco.
    widget.onDone(
      PostCookChoice(
        deductPantry: _hasEffectiveDeduct,
        rows: List.unmodifiable(_rows),
        fridgeServings: _fridge,
        freezerServings: _freezer,
        logToDiary: _hasEffectiveDiary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const MiauCharacter(
                  mood: MiauMood.celebrating,
                  size: 78,
                  float: false,
                  interactive: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l.pcTitle,
                        style: AppTextStyles.display.copyWith(fontSize: 22),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        shoppingCleanName(widget.recipe.title),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Tarjeta 1: lo que sale de En casa, editable; la app lo aprende.
            _PantryCard(
              rows: _rows,
              deduct: _deduct,
              edited: _edited,
              canAdd: _addable.isNotEmpty,
              alreadyDeducted: widget.alreadyDeducted,
              onDeduct: (v) {
                HapticFeedback.selectionClick();
                setState(() => _deduct = v);
              },
              onToggle: (i, on) {
                HapticFeedback.selectionClick();
                setState(() {
                  _rows[i] = _rows[i].copyWith(on: on);
                  _edited = true;
                });
              },
              onStep: _stepRow,
              onAdd: _addFromPantry,
            ),
            const SizedBox(height: 12),
            // Tarjeta 2: Guardar sobras como platos listos (Nevera / Congelador).
            Container(
              padding: const EdgeInsets.all(16),
              decoration: AppTheme.surfaceDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l.pcLeftoversTitle,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.l.pcLeftoversHint,
                    style: TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
                  ),
                  const SizedBox(height: 14),
                  _LeftoverRow(
                    icon: Icons.kitchen_rounded,
                    iconBg: AppColors.sageBg,
                    iconColor: AppColors.sage,
                    title: context.l.pcFridgeLabel,
                    subtitle: context.l.pcFridgeHint,
                    countLabel: context.l.pcServingsCount(_fridge),
                    minusKey: const ValueKey('post-cook-fridge-minus'),
                    plusKey: const ValueKey('post-cook-fridge-plus'),
                    onMinus: _fridge > 0 ? () => _stepFridge(-1) : null,
                    onPlus: _fridge < _maxServings
                        ? () => _stepFridge(1)
                        : null,
                  ),
                  Divider(height: 20, color: AppColors.line),
                  _LeftoverRow(
                    icon: Icons.ac_unit_rounded,
                    iconBg: AppColors.frostBg,
                    iconColor: AppColors.frost,
                    title: context.l.pcFreezerLabel,
                    subtitle: widget.recipe.freezesWell
                        ? context.l.pcFreezerGreat
                        : context.l.pcFreezerHint,
                    countLabel: context.l.pcServingsCount(_freezer),
                    minusKey: const ValueKey('post-cook-freezer-minus'),
                    plusKey: const ValueKey('post-cook-freezer-plus'),
                    onMinus: _freezer > 0 ? () => _stepFreezer(-1) : null,
                    onPlus: _freezer < _maxServings
                        ? () => _stepFreezer(1)
                        : null,
                  ),
                ],
              ),
            ),
            if (widget.diaryKcal case final kcal?) ...[
              const SizedBox(height: 12),
              // Tarjeta 3: apuntarlo en el diario (solo si se lleva).
              Container(
                decoration: AppTheme.surfaceDecoration(),
                child: Material(
                  type: MaterialType.transparency,
                  borderRadius: AppRadius.lgRadius,
                  clipBehavior: Clip.antiAlias,
                  child: SwitchListTile.adaptive(
                    key: const ValueKey('post-cook-diary'),
                    value: _diary,
                    activeThumbColor: AppColors.sage,
                    onChanged: (v) {
                      HapticFeedback.selectionClick();
                      setState(() => _diary = v);
                    },
                    title: Text(
                      context.l.pcDiaryTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                        color: AppColors.ink,
                      ),
                    ),
                    subtitle: Text(
                      context.l.pcDiarySub(kcal),
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            TactileButton(
              label: !_hasAction
                  ? context.l.pcJustClose
                  : (_hasEffectiveDeduct || _fridge > 0 || _freezer > 0)
                  ? context.l.pcConfirm
                  : context.l.pcDiaryOnly,
              icon: _hasAction ? Icons.check_rounded : null,
              onPressed: _submit,
            ),
            const SizedBox(height: 4),
            Center(
              child: TextButton(
                onPressed: () => widget.onDone(null),
                child: Text(context.l.notNow),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeftoverRow extends StatelessWidget {
  const _LeftoverRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.countLabel,
    required this.minusKey,
    required this.plusKey,
    required this.onMinus,
    required this.onPlus,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String countLabel;
  final Key minusKey;
  final Key plusKey;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 19,
          backgroundColor: iconBg,
          child: Icon(icon, size: 19, color: iconColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: AppColors.inkMuted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _CompactStepper(
          label: countLabel,
          minusKey: minusKey,
          plusKey: plusKey,
          onMinus: onMinus,
          onPlus: onPlus,
        ),
      ],
    );
  }
}

class _CompactStepper extends StatelessWidget {
  const _CompactStepper({
    required this.label,
    required this.minusKey,
    required this.plusKey,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final Key minusKey;
  final Key plusKey;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.iconTile,
      shape: StadiumBorder(side: BorderSide(color: AppColors.cardEdge)),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepBtn(
            key: minusKey,
            icon: Icons.remove_rounded,
            tooltip: context.l.less,
            onTap: onMinus,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
          ),
          _StepBtn(
            key: plusKey,
            icon: Icons.add_rounded,
            tooltip: context.l.more,
            onTap: onPlus,
          ),
        ],
      ),
    );
  }
}

class _StepBtn extends StatelessWidget {
  const _StepBtn({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(
            icon,
            size: 18,
            color: onTap == null ? AppColors.line : AppColors.woodDark,
          ),
        ),
      ),
    );
  }
}

/// Tarjeta "Descontar de En casa": cada producto con su casilla y su − / +,
/// y "Añadir algo de la despensa" para lo que la receta no encontró.
class _PantryCard extends StatelessWidget {
  const _PantryCard({
    required this.rows,
    required this.deduct,
    this.alreadyDeducted = false,
    required this.edited,
    required this.canAdd,
    required this.onDeduct,
    required this.onToggle,
    required this.onStep,
    required this.onAdd,
  });

  final List<CookPantryRow> rows;
  final bool deduct;
  final bool alreadyDeducted;
  final bool edited;
  final bool canAdd;
  final ValueChanged<bool> onDeduct;
  final void Function(int index, bool on) onToggle;
  final void Function(int index, bool up) onStep;
  final VoidCallback onAdd;

  static String _amount(PantryUse u) {
    final rounded = (u.used * 100).roundToDouble() / 100;
    final clean = (rounded - rounded.round()).abs() < 0.01
        ? rounded.roundToDouble()
        : rounded;
    return formatQuantityUnit(clean, u.unitOut);
  }

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty && !canAdd) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.surfaceDecoration(),
        child: Row(
          children: [
            Icon(Icons.kitchen_outlined, color: AppColors.inkMuted, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                context.l.pcNoIngredients,
                style: TextStyle(fontSize: 13.5, color: AppColors.inkMuted),
              ),
            ),
          ],
        ),
      );
    }
    final onCount = rows.where((r) => r.on).length;
    return Container(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
      decoration: AppTheme.surfaceDecoration(),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: AppRadius.lgRadius,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile.adaptive(
              value: deduct,
              activeThumbColor: AppColors.sage,
              onChanged: onDeduct,
              title: Text(
                context.l.pcDeductTitle,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: AppColors.ink,
                ),
              ),
              subtitle: Text(
                alreadyDeducted && !deduct
                    ? context.l.pcPlanDeducted
                    : rows.isEmpty
                    ? context.l.pcNoIngredients
                    : context.l.pcDeductSubtitle(onCount),
                style: TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
              ),
            ),
            if (deduct) ...[
              for (var i = 0; i < rows.length; i++)
                _PantryRowTile(
                  key: ValueKey('post-cook-row-${rows[i].use.item.id}'),
                  row: rows[i],
                  amount: _amount(rows[i].use),
                  onToggle: (on) => onToggle(i, on),
                  onMinus: rows[i].on ? () => onStep(i, false) : null,
                  onPlus: () => onStep(i, true),
                ),
              if (canAdd)
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: TextButton.icon(
                    key: const ValueKey('post-cook-add'),
                    onPressed: onAdd,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(context.l.pcAddFromPantry),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
                child: Text(
                  edited ? context.l.pcLearnNote : context.l.pcEditHint,
                  style: TextStyle(
                    fontSize: 12,
                    color: edited ? AppColors.sage : AppColors.inkMuted,
                    fontWeight: edited ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PantryRowTile extends StatelessWidget {
  const _PantryRowTile({
    super.key,
    required this.row,
    required this.amount,
    required this.onToggle,
    required this.onMinus,
    required this.onPlus,
  });

  final CookPantryRow row;
  final String amount;
  final ValueChanged<bool> onToggle;
  final VoidCallback? onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    final name = shoppingCleanName(row.use.item.name);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 8, 0),
      child: Row(
        children: [
          Checkbox(
            value: row.on,
            activeColor: AppColors.sage,
            onChanged: (v) => onToggle(v ?? false),
            semanticLabel: name,
          ),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onToggle(!row.on),
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: row.on ? AppColors.ink : AppColors.inkMuted,
                  decoration: row.on ? null : TextDecoration.lineThrough,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          _CompactStepper(
            label: row.on ? '−$amount' : context.l.pcNotUsed,
            minusKey: ValueKey('post-cook-minus-${row.use.item.id}'),
            plusKey: ValueKey('post-cook-plus-${row.use.item.id}'),
            onMinus: onMinus,
            onPlus: onPlus,
          ),
        ],
      ),
    );
  }
}

/// Elige un producto de la despensa para añadirlo a lo que se gastó.
Future<InventoryItem?> _pickPantryItem(
  BuildContext context,
  List<InventoryItem> items,
) => showModalBottomSheet<InventoryItem>(
  context: context,
  isScrollControlled: true,
  backgroundColor: AppColors.cream,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
  ),
  builder: (_) => _PantryPicker(items: items),
);

class _PantryPicker extends StatefulWidget {
  const _PantryPicker({required this.items});

  final List<InventoryItem> items;

  @override
  State<_PantryPicker> createState() => _PantryPickerState();
}

class _PantryPickerState extends State<_PantryPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final shown = [
      for (final p in widget.items)
        if (q.isEmpty || p.name.toLowerCase().contains(q)) p,
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  context.l.pcPickTitle,
                  style: AppTextStyles.display.copyWith(fontSize: 20),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  autofocus: false,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: context.l.pcSearchPantry,
                    prefixIcon: const Icon(Icons.search_rounded),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: shown.length,
                  itemBuilder: (_, i) {
                    final p = shown[i];
                    return ListTile(
                      title: Text(shoppingCleanName(p.name)),
                      trailing: Text(
                        formatQuantityUnit(p.quantity, p.unit),
                        style: TextStyle(color: AppColors.inkMuted),
                      ),
                      onTap: () => Navigator.of(context).pop(p),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
