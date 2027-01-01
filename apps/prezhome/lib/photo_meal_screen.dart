import 'dart:convert';
import 'dart:typed_data';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/food_log_entry.dart';
import 'services/home_country.dart';
import 'theme/app_theme.dart';
import 'theme/soft_input_border.dart';
import 'utils/friendly_error.dart';
import 'l10n/l10n.dart';
import 'widgets/cat_glow.dart';
import 'widgets/food_image.dart';
import 'widgets/segmented_pill.dart';

/// Registra comida a partir de una foto del plato: la IA estima los alimentos
/// y sus calorías/macros, y luego la persona REVISA y CORRIGE lo detectado
/// antes de guardarlo en su diario. La estimación por foto es aproximada, por
/// eso todo es editable. Replica el patrón de lib/scan_ticket_screen.dart:
/// foto -> IA -> revisión editable -> guardar.
class PhotoMealScreen extends StatefulWidget {
  /// Día del diario sobre el que se registrará la comida (por defecto el que
  /// se está viendo). Se puede cambiar en la pantalla de revisión.
  final DateTime logDate;

  const PhotoMealScreen({super.key, required this.logDate, this.mealType});

  /// Comida ya elegida al entrar (p. ej. desde «+ Merienda»).
  final String? mealType;

  @override
  State<PhotoMealScreen> createState() => _PhotoMealScreenState();
}

class _PhotoMealScreenState extends State<PhotoMealScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  final _picker = ImagePicker();

  bool _processing = false;
  bool _saving = false;

  // Datos estimados (editables).
  List<_MealItemRow> _items = [];
  bool _hasResult = false;
  String _note = '';
  Uint8List? _photo;

  // Raciones que se ha comido respecto a lo que se ve en la foto: al cambiarla
  // se escalan gramos, kcal y macros de todas las filas.
  double _portion = 1;
  static const _portions = [0.5, 1.0, 1.5, 2.0];

  // Tipo de comida y día elegidos para el registro.
  late String? _mealType = widget.mealType;
  late DateTime _logDate;

  @override
  void initState() {
    super.initState();
    _logDate = DateTime(
      widget.logDate.year,
      widget.logDate.month,
      widget.logDate.day,
    );
  }

  @override
  void dispose() {
    for (final it in _items) {
      it.dispose();
    }
    super.dispose();
  }

  Future<void> _pickAndAnalyze(ImageSource source) async {
    final l = context.l;
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 80,
      );
      if (file == null) return;

      setState(() {
        _processing = true;
      });
      final bytes = await file.readAsBytes();
      _photo = bytes;
      final base64Image = base64Encode(bytes);
      final mime = file.mimeType ?? 'image/jpeg';

      final res = await _client.functions.invoke(
        'analyze-meal',
        body: {
          'image_base64': base64Image,
          'mime_type': mime,
          ...HomeCountry.aiLocale,
        },
      );

      final data = res.data;
      if (data is Map && data['meal'] is Map) {
        _applyResult(Map<String, dynamic>.from(data['meal'] as Map));
      } else {
        // Camino en el que invoke devuelve el cuerpo en res.data (2xx con
        // forma inesperada, o versiones que no lanzan en no-2xx).
        throw _errorFrom(data) ?? l.phCantAnalyze;
      }
    } on FunctionException catch (e) {
      // Según la versión de supabase_flutter, invoke lanza FunctionException en
      // respuestas no-2xx (p. ej. el 429 'Has alcanzado tu límite mensual de
      // IA'). El cuerpo real de la función llega en e.details, así que lo
      // extraemos para mostrar el mensaje en español en vez de uno genérico.
      final msg = _errorFrom(e.details) ?? l.phCantAnalyze;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l.phAnalyzeError(msg)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.phAnalyzeFail)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _processing = false;
        });
      }
    }
  }

  /// Extrae el mensaje de error en español que devuelve la función en el
  /// cuerpo { error }. Acepta tanto el cuerpo ya parseado como Map (res.data o
  /// FunctionException.details) como un String con JSON crudo. Devuelve null si
  /// no encuentra un mensaje aprovechable.
  String? _errorFrom(dynamic details) {
    if (details is Map && details['error'] != null) {
      return details['error'].toString();
    }
    if (details is String && details.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(details);
        if (decoded is Map && decoded['error'] != null) {
          return decoded['error'].toString();
        }
      } catch (_) {
        // No era JSON: usamos el texto tal cual.
      }
      return details;
    }
    return null;
  }

  void _applyResult(Map<String, dynamic> meal) {
    String s(dynamic v) => v == null ? '' : v.toString();
    // Los gramos vienen como 'estimated_grams'. La IA usa 0 cuando no puede
    // estimar la porción, así que en ese caso dejamos el campo vacío para no
    // mostrar un "0 g" engañoso que la usuaria tendría que borrar.
    String grams(dynamic v) {
      final n = v is num ? v.toDouble() : double.tryParse(s(v).trim());
      if (n == null || n <= 0) return '';
      return n == n.roundToDouble() ? n.round().toString() : s(v);
    }

    for (final it in _items) {
      it.dispose();
    }
    final items = <_MealItemRow>[];
    final rawItems = meal['items'];
    if (rawItems is List) {
      for (final raw in rawItems) {
        final m = raw is Map ? raw : {};
        items.add(
          _MealItemRow(
            name: s(m['name']),
            grams: grams(m['estimated_grams']),
            calories: s(m['calories']),
            protein: s(m['protein']),
            carbs: s(m['carbs']),
            fat: s(m['fat']),
          ),
        );
      }
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    setState(() {
      _items = items;
      _note = s(meal['note']);
      _hasResult = true;
      _portion = 1;
      // Si es de hoy, la comida que toca por la hora (se puede cambiar).
      if (_mealType == null && _logDate == today) {
        _mealType = mealTypeForHour(now.hour);
      }
    });
  }

  static String _portionLabel(double p) => switch (p) {
    0.5 => '½',
    1.5 => '1½',
    _ => p.round().toString(),
  };

  void _setPortion(double p) {
    if (p == _portion) return;
    final f = p / _portion;
    setState(() {
      for (final it in _items) {
        it.scaleBy(f);
      }
      _portion = p;
    });
  }

  double _num(String v) => double.tryParse(v.trim().replaceAll(',', '.')) ?? 0;

  double? _nullableNum(String v) {
    final t = v.trim();
    if (t.isEmpty) return null;
    return double.tryParse(t.replaceAll(',', '.'));
  }

  // El total se recalcula SIEMPRE desde las filas editables, no desde el
  // meal['total_calories'] que devuelve la IA: ese campo del contrato es solo
  // informativo y queda obsoleto en cuanto la usuaria corrige una fila, por eso
  // no se usa ni se coteja.
  double get _totalCalories =>
      _items.fold(0.0, (a, it) => a + _num(it.calories.text));

  Future<void> _save() async {
    setState(() {
      _saving = true;
    });
    try {
      final user = _client.auth.currentUser;
      if (user == null) throw 'No autenticado';

      final rows = <Map<String, dynamic>>[];
      for (final it in _items) {
        final name = it.name.text.trim();
        if (name.isEmpty) continue;
        final entry = FoodLogEntry(
          userId: user.id,
          logDate: _logDate,
          mealType: _mealType,
          name: name,
          calories: _nullableNum(it.calories.text),
          protein: _nullableNum(it.protein.text),
          carbs: _nullableNum(it.carbs.text),
          fat: _nullableNum(it.fat.text),
          source: 'foto',
        );
        rows.add(entry.toInsertMap());
      }

      if (rows.isEmpty) {
        throw context.l.phAddOne;
      }

      await _client.from('food_log_entries').insert(rows);

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.nutSaveError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.phTitle)),
      body: _processing
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CatGlow(
                      child: Image.asset(
                        'assets/images/ilust_foto_plato.png',
                        width: 128,
                        height: 128,
                        cacheWidth: 384,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const CircularProgressIndicator(),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      context.l.phLooking,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMuted,
                    ),
                  ],
                ),
              ),
            )
          : _hasResult
          ? _buildReview()
          : _buildStart(),
    );
  }

  Widget _buildStart() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 148,
                  height: 148,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.peachBg,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: CatGlow(
                    child: Image.asset(
                      'assets/images/ilust_foto_plato.png',
                      cacheWidth: 360,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                context.l.phStartTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                context.l.phStartSub,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMuted,
              ),
              const SizedBox(height: AppSpacing.xl),
              FilledButton.icon(
                onPressed: () => _pickAndAnalyze(ImageSource.camera),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.action,
                  foregroundColor: AppColors.onAction,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                icon: const Icon(Icons.camera_alt_outlined),
                label: Text(context.l.takePhoto),
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => _pickAndAnalyze(ImageSource.gallery),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  minimumSize: const Size.fromHeight(50),
                  side: BorderSide(color: AppColors.cardEdge, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(context.l.rdGallery),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _sum(TextEditingController Function(_MealItemRow) f) =>
      _items.fold(0.0, (a, it) => a + _num(f(it).text));

  Widget _buildReview() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              _summaryCard(),
              const SizedBox(height: 20),
              _sectionLabel(context.l.phPortion),
              const SizedBox(height: 8),
              SegmentedPill(
                labels: [for (final p in _portions) '×${_portionLabel(p)}'],
                selected: _portions.indexOf(_portion),
                onChanged: (i) => _setPortion(_portions[i]),
              ),
              const SizedBox(height: 20),
              _sectionLabel(context.l.phMealType),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final t in FoodLogEntry.mealTypeLabels.keys)
                    _ChoicePill(
                      label: context.l.mealType(t),
                      selected: _mealType == t,
                      onTap: () =>
                          setState(() => _mealType = _mealType == t ? null : t),
                    ),
                  _ChoicePill(
                    label: _dayLabel(),
                    icon: Icons.event_outlined,
                    selected: false,
                    onTap: _pickDay,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _sectionLabel(context.l.phFoods(_items.length)),
                  ),
                  TextButton.icon(
                    onPressed: _addFood,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(context.l.phAddFood),
                  ),
                ],
              ),
              if (_items.isEmpty)
                Text(context.l.phNothing, style: AppTextStyles.bodyMuted),
              for (final it in _items) _foodCard(it),
            ],
          ),
        ),
        _bottomBar(),
      ],
    );
  }

  Widget _sectionLabel(String text) =>
      Text(text, style: AppTextStyles.labelMuted);

  String _dayLabel() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (_logDate == today) return context.l.today;
    return DateFormat.MMMd().format(_logDate);
  }

  Future<void> _pickDay() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _logDate,
      firstDate: DateTime(now.year - 3),
      lastDate: DateTime(now.year, now.month, now.day),
    );
    if (picked == null || !mounted) return;
    setState(() => _logDate = DateTime(picked.year, picked.month, picked.day));
  }

  /// Foto, total de kcal y reparto de macros en una barra de colores.
  Widget _summaryCard() {
    final p = _sum((i) => i.protein), c = _sum((i) => i.carbs);
    final f = _sum((i) => i.fat);
    final parts = [
      (p * 4, AppColors.sage),
      (c * 4, AppColors.gold),
      (f * 9, AppColors.terracotta),
    ];
    final energy = parts.fold(0.0, (a, e) => a + e.$1);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (_photo != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: Image.memory(
                    _photo!,
                    width: 92,
                    height: 92,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l.kcalAmount(_totalCalories.round()),
                      style: AppTextStyles.display,
                    ),
                    const SizedBox(height: 2),
                    Text(context.l.phApprox, style: AppTextStyles.bodyMuted),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 8,
              child: energy <= 0
                  ? ColoredBox(color: AppColors.line)
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final e in parts)
                          if (e.$1 > 0)
                            Expanded(
                              flex: (e.$1 * 10).round().clamp(1, 1 << 30),
                              child: ColoredBox(color: e.$2),
                            ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 14,
            runSpacing: 4,
            children: [
              _macroLegend(AppColors.sage, context.l.diaProtein, p),
              _macroLegend(AppColors.gold, context.l.diaCarbs, c),
              _macroLegend(AppColors.terracotta, context.l.diaFat, f),
            ],
          ),
          if (_note.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(_note, style: AppTextStyles.bodyMuted),
          ],
        ],
      ),
    );
  }

  Widget _macroLegend(Color color, String label, double grams) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 6),
      Text('$label ${_fmtG(grams)} g', style: AppTextStyles.label),
    ],
  );

  static String _fmtG(double v) => v >= 10 || v == v.roundToDouble()
      ? v.round().toString()
      : v.toStringAsFixed(1).replaceAll('.', ',');

  /// Tarjeta por alimento con los gramos a mano (± 10 g) y los macros en
  /// pastillas de color; tocar el nombre abre la edición completa.
  Widget _foodCard(_MealItemRow it) {
    void step(double d) {
      final g = _num(it.grams.text);
      final next = (g + d).clamp(0, 5000).toDouble();
      if (g <= 0 || next <= 0) return;
      setState(() {
        it.grams.text = _fmtG(next);
        it.scaleToGrams();
      });
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _editFood(it),
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Row(
              children: [
                FoodImage(name: it.name.text, size: 42, radius: 12),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    it.name.text.isEmpty ? context.l.phFood : it.name.text,
                    style: AppTextStyles.bodyStrong,
                  ),
                ),
                Text(
                  '${_num(it.calories.text).round()} kcal',
                  style: AppTextStyles.title,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.iconTile,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: context.l.phLess,
                      onPressed: () => step(-10),
                      icon: const Icon(Icons.remove_rounded, size: 18),
                    ),
                    Text(
                      _num(it.grams.text) > 0
                          ? '${_fmtG(_num(it.grams.text))} g'
                          : '— g',
                      style: AppTextStyles.bodyStrong,
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: context.l.phMore,
                      onPressed: () => step(10),
                      icon: const Icon(Icons.add_rounded, size: 18),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              _macroChip(AppColors.sageBg, AppColors.sage, 'P', it.protein),
              const SizedBox(width: 6),
              _macroChip(AppColors.goldBg, AppColors.gold, 'C', it.carbs),
              const SizedBox(width: 6),
              _macroChip(
                AppColors.terracottaBg,
                AppColors.terracotta,
                'G',
                it.fat,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _macroChip(
    Color bg,
    Color fg,
    String letter,
    TextEditingController c,
  ) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      '$letter ${_fmtG(_num(c.text))}',
      style: AppTextStyles.label.copyWith(
        color: fg,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  void _addFood() {
    final it = _MealItemRow();
    setState(() => _items.add(it));
    _editFood(it);
  }

  /// Hoja para corregir un alimento: etiquetas encima de cada campo.
  Future<void> _editFood(_MealItemRow it) async {
    final remove = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          20 + MediaQuery.of(ctx).viewInsets.bottom,
        ),
        child: StatefulBuilder(
          builder: (ctx, setSheet) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(ctx.l.phEditFood, style: AppTextStyles.sheetTitle),
              const SizedBox(height: 16),
              _field(ctx.l.phFood, it.name, text: true),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _field(
                      ctx.l.phGrams,
                      it.grams,
                      onChanged: () => setSheet(it.scaleToGrams),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _field(
                      'Kcal',
                      it.calories,
                      onChanged: () => setSheet(it.captureRef),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _field(
                      ctx.l.diaProteinG,
                      it.protein,
                      onChanged: () => setSheet(it.captureRef),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _field(
                      ctx.l.diaCarbsG,
                      it.carbs,
                      onChanged: () => setSheet(it.captureRef),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _field(
                      ctx.l.diaFatG,
                      it.fat,
                      onChanged: () => setSheet(it.captureRef),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, false),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.action,
                  foregroundColor: AppColors.onAction,
                  minimumSize: const Size.fromHeight(48),
                ),
                child: Text(ctx.l.ok),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: TextButton.styleFrom(foregroundColor: AppColors.expired),
                child: Text(ctx.l.remove),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    setState(() {
      if (remove == true) {
        _items.remove(it);
        // Se libera después del cierre de la hoja (sus campos ya no existen).
        WidgetsBinding.instance.addPostFrameCallback((_) => it.dispose());
      }
    });
  }

  Widget _field(
    String label,
    TextEditingController c, {
    bool text = false,
    VoidCallback? onChanged,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: AppTextStyles.labelMuted),
      const SizedBox(height: 6),
      TextField(
        controller: c,
        onChanged: onChanged == null ? null : (_) => onChanged(),
        keyboardType: text
            ? TextInputType.text
            : const TextInputType.numberWithOptions(decimal: true),
        style: AppTextStyles.body,
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: AppColors.card,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          border: SoftInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            borderSide: BorderSide(color: AppColors.cardEdge),
          ),
          enabledBorder: SoftInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            borderSide: BorderSide(color: AppColors.cardEdge),
          ),
        ),
      ),
    ],
  );

  Widget _bottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: FilledButton(
          onPressed: _saving ? null : _save,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.action,
            foregroundColor: AppColors.onAction,
            minimumSize: const Size.fromHeight(50),
          ),
          child: _saving
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  '${context.l.phSave} · ${context.l.kcalAmount(_totalCalories.round())}',
                ),
        ),
      ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.cream : AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.ink : AppColors.card,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? AppColors.ink : AppColors.cardEdge,
          ),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 16, color: fg),
                  const SizedBox(width: 6),
                ],
                Text(label, style: AppTextStyles.label.copyWith(color: fg)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Una fila editable de alimento detectado (o añadido a mano). Cada campo
/// numérico es un TextEditingController que hay que liberar con dispose().
/// Los gramos ('grams') son la porción aproximada estimada por la IA: ayudan
/// a la usuaria a juzgar y corregir las kcal con criterio, pero NO se guardan
/// en la BD (food_log_entries no tiene columna de gramos); solo sirven de
/// contexto en la pantalla de revisión.
class _MealItemRow {
  final TextEditingController name;
  final TextEditingController grams;
  final TextEditingController calories;
  final TextEditingController protein;
  final TextEditingController carbs;
  final TextEditingController fat;

  _MealItemRow({
    String name = '',
    String grams = '',
    String calories = '',
    String protein = '',
    String carbs = '',
    String fat = '',
  }) : name = TextEditingController(text: name),
       grams = TextEditingController(text: grams),
       calories = TextEditingController(text: calories),
       protein = TextEditingController(text: protein),
       carbs = TextEditingController(text: carbs),
       fat = TextEditingController(text: fat) {
    captureRef();
  }

  // Gramos y valores de referencia: al cambiar los gramos, kcal y macros se
  // recalculan en proporción desde aquí (sin arrastrar redondeos al teclear).
  double? _refGrams;
  List<double?> _refValues = const [];

  List<TextEditingController> get _values => [calories, protein, carbs, fat];

  static double? _parse(String v) {
    final t = v.trim();
    if (t.isEmpty) return null;
    return double.tryParse(t.replaceAll(',', '.'));
  }

  static String _fmt(double v) {
    if (v >= 10) return v.round().toString();
    final r = (v * 10).round() / 10;
    return r == r.roundToDouble() ? r.round().toString() : r.toString();
  }

  /// Toma lo escrito ahora como referencia (tras corregir un valor a mano).
  void captureRef() {
    _refGrams = _parse(grams.text);
    _refValues = [for (final c in _values) _parse(c.text)];
  }

  /// Recalcula kcal y macros en proporción a los gramos escritos.
  void scaleToGrams() {
    final g = _parse(grams.text);
    final ref = _refGrams;
    if (g == null || g <= 0 || ref == null || ref <= 0) return;
    final f = g / ref;
    final values = _values;
    for (var i = 0; i < values.length; i++) {
      final v = _refValues[i];
      if (v != null) values[i].text = _fmt(v * f);
    }
  }

  /// Multiplica la porción entera (raciones): gramos, kcal y macros.
  void scaleBy(double f) {
    for (final c in [grams, ..._values]) {
      final v = _parse(c.text);
      if (v != null) c.text = _fmt(v * f);
    }
    captureRef();
  }

  void dispose() {
    name.dispose();
    grams.dispose();
    calories.dispose();
    protein.dispose();
    carbs.dispose();
    fat.dispose();
  }
}

/// Comida que toca a esta hora, para proponerla al registrar desde una foto.
String mealTypeForHour(int hour) {
  if (hour < 11) return 'breakfast';
  if (hour < 16) return 'lunch';
  if (hour < 20) return 'snack';
  return 'dinner';
}
