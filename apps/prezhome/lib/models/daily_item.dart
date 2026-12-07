/// Algo que en casa se hace o se toma cada día (kéfir, yogur casero, pan,
/// café…). Tabla `daily_items`.
class DailyItem {
  const DailyItem({
    this.id,
    required this.homeId,
    required this.name,
    this.recipeId,
    this.everyDays,
    this.batchQty,
    this.unit = 'ml',
    this.portionQty,
    this.takers = const [],
    this.mealType = 'breakfast',
    this.portionKcal,
    this.logToDiary = true,
    this.active = true,
    this.createdAt,
  });

  final String? id;
  final String homeId;
  final String name;

  /// Receta con la que se hace: una tanda es la receta tal cual.
  final String? recipeId;

  /// Cada cuántos días se hace en casa; null si se compra.
  final int? everyDays;

  /// Lo que sale de una tanda, en [unit].
  final double? batchQty;
  final String unit;

  /// Lo que toma cada persona al día, en [unit].
  final double? portionQty;

  /// Quién lo toma: ids de cuentas (con diario) o de personas de casa.
  final List<String> takers;
  final String mealType;

  /// Calorías de una toma; sin ellas no se apunta en el diario.
  final double? portionKcal;
  final bool logToDiary;
  final bool active;
  final DateTime? createdAt;

  bool get homemade => everyDays != null;

  /// Lo que se gasta en casa al día entre todos, en [unit].
  double get dailyUse => (portionQty ?? 0) * takers.length;

  factory DailyItem.fromMap(Map<String, dynamic> m) => DailyItem(
    id: m['id'] as String?,
    homeId: m['home_id'] as String? ?? '',
    name: m['name'] as String? ?? '',
    recipeId: m['recipe_id'] as String?,
    everyDays: (m['every_days'] as num?)?.toInt(),
    batchQty: (m['batch_qty'] as num?)?.toDouble(),
    unit: m['unit'] as String? ?? 'ml',
    portionQty: (m['portion_qty'] as num?)?.toDouble(),
    takers: [for (final t in (m['takers'] as List?) ?? const []) '$t'],
    mealType: m['meal_type'] as String? ?? 'breakfast',
    portionKcal: (m['portion_kcal'] as num?)?.toDouble(),
    logToDiary: m['log_to_diary'] as bool? ?? true,
    active: m['active'] as bool? ?? true,
    createdAt: DateTime.tryParse('${m['created_at'] ?? ''}')?.toLocal(),
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'name': name.trim(),
    'recipe_id': recipeId,
    'every_days': everyDays,
    'batch_qty': everyDays == null ? null : batchQty,
    'unit': unit,
    'portion_qty': portionQty,
    'takers': takers,
    'meal_type': mealType,
    'portion_kcal': portionKcal,
    'log_to_diary': logToDiary,
    'active': active,
  };
}
