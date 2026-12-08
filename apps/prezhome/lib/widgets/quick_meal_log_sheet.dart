import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/l10n.dart';
import '../models/food_log_entry.dart';
import '../photo_meal_screen.dart';
import '../services/home_country.dart';
import '../theme/app_section.dart';
import '../theme/app_theme.dart';
import '../theme/soft_input_border.dart';

/// Tipo de comida que toca según la hora: lo que se apunta suele ser lo que
/// se acaba de comer.
String mealTypeForHour(int hour) {
  if (hour < 11) return 'breakfast';
  if (hour < 16) return 'lunch';
  if (hour < 20) return 'snack';
  if (hour < 23) return 'dinner';
  return 'snack';
}

/// Lo que más se repite en el diario (últimos 60 días), con sus datos de la
/// última vez, para apuntarlo de nuevo con un toque.
List<FoodLogEntry> frequentFoods(List<FoodLogEntry> rows, {int max = 6}) {
  final counts = <String, int>{};
  final latest = <String, FoodLogEntry>{};
  for (final e in rows) {
    final key = e.name.trim().toLowerCase();
    if (key.isEmpty) continue;
    counts[key] = (counts[key] ?? 0) + 1;
    final seen = latest[key];
    if (seen == null || e.logDate.isAfter(seen.logDate)) latest[key] = e;
  }
  final keys = counts.keys.toList()
    ..sort((a, b) => counts[b]!.compareTo(counts[a]!));
  return [for (final k in keys.take(max)) latest[k]!];
}

/// "Apuntar lo que he comido": dos toques desde cualquier pantalla. Devuelve
/// true si se guardó algo en el diario de hoy.
Future<bool> showQuickMealLog(BuildContext context) async {
  final result = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (sheetContext) => SectionScope.wrap(
      sheetContext,
      section: AppSection.comida,
      child: const _QuickMealSheet(),
    ),
  );
  if (!context.mounted || result == null) return false;
  if (result == 'foto') {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PhotoMealScreen(logDate: DateTime.now()),
      ),
    );
    return changed == true;
  }
  return true;
}

class _QuickMealSheet extends StatefulWidget {
  const _QuickMealSheet();

  @override
  State<_QuickMealSheet> createState() => _QuickMealSheetState();
}

class _QuickMealSheetState extends State<_QuickMealSheet> {
  final _text = TextEditingController();
  final _client = Supabase.instance.client;
  String _mealType = mealTypeForHour(DateTime.now().hour);
  List<FoodLogEntry> _frequent = const [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadFrequent();
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _loadFrequent() async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    try {
      final since = DateTime.now().subtract(const Duration(days: 60));
      final rows = await _client
          .from('food_log_entries')
          .select()
          .eq('user_id', user.id)
          .gte('log_date', since.toIso8601String().split('T').first)
          .order('log_date', ascending: false)
          .limit(300);
      final list = [
        for (final r in rows as List)
          FoodLogEntry.fromMap(Map<String, dynamic>.from(r as Map)),
      ];
      if (mounted) setState(() => _frequent = frequentFoods(list));
    } catch (e) {
      debugPrint('QuickMeal frequent error: $e');
    }
  }

  Future<void> _insert(List<FoodLogEntry> entries) async {
    await _client.from('food_log_entries').insert([
      for (final e in entries) e.toInsertMap(),
    ]);
  }

  void _finish(String message) {
    HapticFeedback.mediumImpact();
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context, 'saved');
    messenger.showSnackBar(SnackBar(content: Text(message), persist: false));
  }

  String _kcalText(double v) => v.round().toString();

  Future<void> _repeat(FoodLogEntry e) async {
    final user = _client.auth.currentUser;
    if (user == null || _saving) return;
    setState(() => _saving = true);
    try {
      await _insert([
        FoodLogEntry(
          userId: user.id,
          logDate: DateTime.now(),
          mealType: _mealType,
          name: e.name,
          calories: e.calories,
          protein: e.protein,
          carbs: e.carbs,
          fat: e.fat,
        ),
      ]);
      if (!mounted) return;
      _finish(
        e.calories == null
            ? context.l.mealQuickDoneNoKcal(e.name)
            : context.l.mealQuickDone(e.name, _kcalText(e.calories!)),
      );
    } catch (err) {
      debugPrint('QuickMeal repeat error: $err');
      _fail();
    }
  }

  void _fail() {
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l.mealQuickError),
        backgroundColor: AppColors.expired,
      ),
    );
  }

  /// Pide a la IA una estimación de lo escrito. Si falla (sin conexión, tope
  /// mensual…) se apunta igualmente, sin calorías, para no perder lo comido.
  Future<List<Map<String, dynamic>>> _estimate(String text) async {
    try {
      final res = await _client.functions.invoke(
        'analyze-meal',
        body: {'mode': 'text', 'text': text, ...HomeCountry.aiLocale},
      );
      final data = res.data;
      if (data is Map && data['meal'] is Map) {
        final items = (data['meal'] as Map)['items'];
        if (items is List) {
          return [
            for (final i in items)
              if (i is Map) Map<String, dynamic>.from(i),
          ];
        }
      }
    } catch (e) {
      debugPrint('QuickMeal estimate error: $e');
    }
    return const [];
  }

  Future<void> _save() async {
    final text = _text.text.trim();
    final user = _client.auth.currentUser;
    if (text.isEmpty || user == null || _saving) return;
    setState(() => _saving = true);
    final items = await _estimate(text);
    final today = DateTime.now();
    double? pos(Object? v) => v is num && v > 0 ? v.toDouble() : null;
    final entries = [
      for (final i in items)
        if ((i['name'] as String?)?.trim().isNotEmpty ?? false)
          FoodLogEntry(
            userId: user.id,
            logDate: today,
            mealType: _mealType,
            name: (i['name'] as String).trim(),
            calories: pos(i['calories']),
            protein: pos(i['protein']),
            carbs: pos(i['carbs']),
            fat: pos(i['fat']),
          ),
    ];
    final withoutEstimate = entries.isEmpty;
    if (withoutEstimate) {
      entries.add(
        FoodLogEntry(
          userId: user.id,
          logDate: today,
          mealType: _mealType,
          name: text,
        ),
      );
    }
    try {
      await _insert(entries);
    } catch (e) {
      debugPrint('QuickMeal save error: $e');
      _fail();
      return;
    }
    if (!mounted) return;
    final total = entries.fold<double>(0, (s, e) => s + (e.calories ?? 0));
    final name = entries.length == 1 ? entries.first.name : text;
    _finish(
      withoutEstimate || total == 0
          ? context.l.mealQuickDoneNoKcal(name)
          : context.l.mealQuickDone(name, _kcalText(total)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = SectionScope.colorsOf(context)!;
    const types = ['breakfast', 'lunch', 'snack', 'dinner'];
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          MediaQuery.viewInsetsOf(context).bottom + AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.l.mealQuickTitle,
              style: AppTextStyles.headline.copyWith(color: c.text),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _text,
              autofocus: true,
              enabled: !_saving,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _save(),
              decoration: InputDecoration(
                hintText: context.l.mealQuickHint,
                filled: true,
                fillColor: AppColors.card,
                enabledBorder: SoftInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: AppColors.cardEdge),
                ),
                focusedBorder: SoftInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: c.color, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final t in types)
                  ChoiceChip(
                    label: Text(context.l.mealType(t)),
                    selected: _mealType == t,
                    selectedColor: c.tint,
                    labelStyle: TextStyle(
                      color: _mealType == t ? c.text : AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                    onSelected: _saving
                        ? null
                        : (_) => setState(() => _mealType = t),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check_rounded),
              label: Text(context.l.mealQuickSave),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: _saving ? null : () => Navigator.pop(context, 'foto'),
              icon: Icon(Icons.photo_camera_outlined, color: c.text),
              label: Text(context.l.mealQuickPhoto),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                side: BorderSide(color: AppColors.cardEdge),
                foregroundColor: AppColors.ink,
              ),
            ),
            if (_frequent.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                context.l.mealQuickRepeat,
                style: AppTextStyles.label.copyWith(color: c.text),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final e in _frequent)
                    ActionChip(
                      label: Text(e.name),
                      backgroundColor: AppColors.card,
                      side: BorderSide(color: AppColors.cardEdge),
                      onPressed: _saving ? null : () => _repeat(e),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
