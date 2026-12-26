/// Grupo de edad de una persona de casa. Decide la ración que cuenta en el
/// plan y si se abre lo de los peques. Lógica PURA, sin Flutter.
enum AgeGroup {
  baby('baby'),
  child('child'),
  teen('teen'),
  adult('adult');

  const AgeGroup(this.id);
  final String id;

  static AgeGroup? byId(Object? id) {
    for (final g in values) {
      if (g.id == id) return g;
    }
    return null;
  }

  /// Bebé y niño piden fecha de nacimiento (el bebé con mes).
  bool get asksBirth => this == baby || this == child;
}

/// Persona de casa con su edad. Sirve igual para quien tiene cuenta y para
/// quien no (tabla `home_people`).
class HomePerson {
  const HomePerson({
    this.id,
    required this.name,
    this.group = AgeGroup.adult,
    this.birthDate,
    this.avatar,
  });

  final String? id;
  final String name;

  /// Lo que se eligió al apuntarla. Si hay [birthDate], manda la edad real
  /// (un bebé pasa a niño solo con el tiempo): ver [groupOn].
  final AgeGroup group;

  /// Bebé: primer día del mes en que nació. Niño: 1 de julio del año.
  final DateTime? birthDate;

  /// Clave de su dibujo de perfil (ver PersonAvatars); null = su inicial.
  final String? avatar;

  /// Meses cumplidos en [today]; null sin fecha.
  int? monthsOn(DateTime today) {
    final b = birthDate;
    if (b == null) return null;
    var m = (today.year - b.year) * 12 + today.month - b.month;
    if (today.day < b.day) m--;
    return m < 0 ? 0 : m;
  }

  AgeGroup groupOn(DateTime today) {
    final months = monthsOn(today);
    if (months == null) return group;
    if (months < 36) return AgeGroup.baby;
    if (months < 12 * 12) return AgeGroup.child;
    if (months < 18 * 12) return AgeGroup.teen;
    return AgeGroup.adult;
  }

  bool isKidOn(DateTime today) {
    final g = groupOn(today);
    return g == AgeGroup.baby || g == AgeGroup.child;
  }

  /// Menor de edad (también adolescentes): sale en Peques con su cole,
  /// comedor y extraescolares.
  bool isMinorOn(DateTime today) => groupOn(today) != AgeGroup.adult;

  /// Parte de una ración de adulto que come, para sumar raciones del plan.
  /// Aproximado a propósito: menos de 1 año no cuenta, hasta los 4 media,
  /// hasta los 12 tres cuartos.
  double portionOn(DateTime today) {
    final months = monthsOn(today);
    if (months != null) {
      if (months < 12) return 0;
      if (months < 48) return 0.5;
      if (months < 12 * 12) return 0.75;
      return 1;
    }
    return switch (group) {
      AgeGroup.baby => 0.5,
      AgeGroup.child => 0.75,
      _ => 1,
    };
  }

  HomePerson copyWith({
    String? name,
    AgeGroup? group,
    DateTime? birthDate,
    String? avatar,
  }) => HomePerson(
    id: id,
    avatar: avatar ?? this.avatar,
    name: name ?? this.name,
    group: group ?? this.group,
    birthDate: (group ?? this.group).asksBirth
        ? (birthDate ?? this.birthDate)
        : null,
  );

  factory HomePerson.fromMap(Map<String, dynamic> m) => HomePerson(
    id: m['id'] as String?,
    name: (m['name'] as String?) ?? '',
    group: AgeGroup.byId(m['kind']) ?? AgeGroup.adult,
    birthDate: DateTime.tryParse('${m['birth_date'] ?? ''}'),
    avatar: m['avatar'] as String?,
  );

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'name': name,
    'kind': group.id,
    if (avatar != null) 'avatar': avatar,
    if (birthDate != null)
      'birth_date':
          '${birthDate!.year.toString().padLeft(4, '0')}-'
          '${birthDate!.month.toString().padLeft(2, '0')}-'
          '${birthDate!.day.toString().padLeft(2, '0')}',
  };
}
