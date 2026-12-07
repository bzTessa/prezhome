import 'dart:convert';
import 'dart:typed_data';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/food_log_entry.dart';
import 'services/home_country.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'l10n/l10n.dart';
import 'widgets/cat_glow.dart';
import 'theme/soft_input_border.dart';

/// Registra comida a partir de una foto del plato: la IA estima los alimentos
/// y sus calorías/macros, y luego la persona REVISA y CORRIGE lo detectado
/// antes de guardarlo en su diario. La estimación por foto es aproximada, por
/// eso todo es editable. Replica el patrón de lib/scan_ticket_screen.dart:
/// foto -> IA -> revisión editable -> guardar.
class PhotoMealScreen extends StatefulWidget {
  /// Día del diario sobre el que se registrará la comida (por defecto el que
  /// se está viendo). Se puede cambiar en la pantalla de revisión.
  final DateTime logDate;

  const PhotoMealScreen({super.key, required this.logDate});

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
  String? _mealType;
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
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: CatGlow(
                    child: Image.asset(
                      'assets/images/ilust_foto_plato.png',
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
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: AppColors.onTerracotta,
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

  Widget _buildReview() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: AppTheme.cardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_photo != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(
                          _photo!,
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Text(
                      context.l.phReview,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l.phApprox,
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                    if (_note.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.cream,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              size: 18,
                              color: AppColors.wood,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _note,
                                style: TextStyle(
                                  color: AppColors.inkMuted,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      context.l.phPortion,
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final p in _portions)
                          ChoiceChip(
                            label: Text('×${_portionLabel(p)}'),
                            selected: _portion == p,
                            onSelected: (_) => _setPortion(p),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _mealType,
                      isExpanded: true,
                      decoration: _dec(context.l.phMealType),
                      items: [
                        DropdownMenuItem<String>(
                          value: null,
                          child: Text(context.l.phNoType),
                        ),
                        ...FoodLogEntry.mealTypeLabels.entries.map(
                          (e) => DropdownMenuItem<String>(
                            value: e.key,
                            child: Text(context.l.mealType(e.key)),
                          ),
                        ),
                      ],
                      onChanged: (v) => setState(() {
                        _mealType = v;
                      }),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () async {
                        final now = DateTime.now();
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _logDate,
                          firstDate: DateTime(now.year - 3),
                          lastDate: DateTime(now.year, now.month, now.day),
                        );
                        if (!mounted) return;
                        if (picked != null) {
                          setState(() {
                            _logDate = DateTime(
                              picked.year,
                              picked.month,
                              picked.day,
                            );
                          });
                        }
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: InputDecorator(
                        decoration: _dec(context.l.day),
                        child: Text(DateFormat.yMd().format(_logDate)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (_items.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    context.l.phNothing,
                    style: TextStyle(color: AppColors.inkMuted),
                  ),
                ),
              Row(
                children: [
                  Text(
                    context.l.phFoods(_items.length),
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 1,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => setState(() {
                      _items.add(_MealItemRow());
                    }),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(context.l.phAddFood),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ..._items.asMap().entries.map((e) => _itemCard(e.key, e.value)),
            ],
          ),
        ),
        _bottomBar(),
      ],
    );
  }

  Widget _itemCard(int index, _MealItemRow it) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.cardDecoration(radius: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: it.name,
                  decoration: _dec(context.l.phFood),
                ),
              ),
              IconButton(
                tooltip: context.l.remove,
                icon: Icon(Icons.close, color: AppColors.expired),
                onPressed: () => setState(() {
                  _items.removeAt(index);
                  it.dispose();
                }),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Porción aproximada (gramos estimados por la IA) junto a las kcal:
          // ver los gramos ayuda a la usuaria a corregir las calorías con
          // criterio ("esto no eran 300 g, eran 150"). No se persiste en la BD.
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: it.grams,
                  onChanged: (_) => setState(it.scaleToGrams),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec(context.l.phGrams),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: it.calories,
                  onChanged: (_) => setState(it.captureRef),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec('Kcal'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: it.protein,
                  onChanged: (_) => setState(it.captureRef),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec(context.l.phP),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: it.carbs,
                  onChanged: (_) => setState(it.captureRef),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec(context.l.phC),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: it.fat,
                  onChanged: (_) => setState(it.captureRef),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _dec(context.l.phF),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.total,
                  style: TextStyle(color: AppColors.inkMuted),
                ),
                Text(
                  context.l.kcalAmount(_totalCalories.round()),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const CircularProgressIndicator()
                    : Text(context.l.phSave),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _dec(String label) => InputDecoration(
    labelText: label,
    isDense: true,
    filled: true,
    fillColor: AppColors.cream,
    border: SoftInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );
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
