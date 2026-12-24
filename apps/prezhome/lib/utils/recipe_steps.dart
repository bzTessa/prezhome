/// Lógica PURA de los pasos de una receta (para la vista y el modo cocina).
library;

import 'measure_format.dart';

/// Separa el texto de instrucciones en pasos. Prueba por líneas, luego por
/// numeración "1. 2. 3." y, como último recurso, por frases. Quita el número
/// inicial de cada paso (la UI pone el suyo).
List<String> splitRecipeSteps(String instructions) {
  List<String> clean(Iterable<String> parts) =>
      parts.map((s) => s.trim()).where((s) => s.isNotEmpty).toList();

  var parts = clean(instructions.split(RegExp(r'\n+')));
  if (parts.length <= 1) {
    parts = clean(instructions.split(RegExp(r'(?=\d+[\.\)]\s)')));
  }
  if (parts.length <= 1) {
    parts = clean(instructions.split(RegExp(r'(?<=[\.\!])\s+(?=[A-ZÁÉÍÓÚÑ])')));
  }
  return clean(parts.map((s) => s.replaceFirst(RegExp(r'^\d+[\.\)]\s*'), '')));
}

/// Primer tiempo que menciona el paso, en minutos. Null si no menciona
/// ninguno.
int? stepTimerMinutes(String step) => stepTimers(step).firstOrNull;

const _numberWords = <String, double>{
  'un': 1, 'una': 1, 'dos': 2, 'tres': 3, 'cuatro': 4, 'cinco': 5, //
  'seis': 6, 'siete': 7, 'ocho': 8, 'nueve': 9, 'diez': 10, 'doce': 12, //
  'quince': 15, 'veinte': 20, 'veinticinco': 25, 'treinta': 30, //
  'cuarenta': 40, 'cincuenta': 50, 'sesenta': 60,
};

final _num = '(\\d+(?:[.,]\\d+)?|½|${_numberWords.keys.join('|')})';

/// "25 minutos", "10-12 min", "1 h 15 min", "hora y media", "media hora".
final _timeRe = RegExp(
  '(?<![a-záéíóúñ\\d.,])(?:'
  '(?<half>media hora)|(?<quarters>tres cuartos de hora)|'
  '(?<quarter>(?:un )?cuarto de hora)|(?<bare>hora y (?:media|cuarto))|'
  '(?:$_num\\s*(?:-|–|a|o)\\s*)?$_num\\s*'
  '(?:(?<h>h|horas?|hours?)(?![a-z])'
  '(?:\\s*(?:y\\s*)?(?:(?<extra>media|cuarto)|(?<hm>\\d+)\\s*min[a-z]*))?'
  '|(?<m>min)(?:utos?|utes?|uten|uti|s)?(?![a-z])))',
);

/// Todos los tiempos de espera de un paso, en minutos y en orden ("sofríe 5
/// minutos y cuece 18" lleva dos), para ofrecer un temporizador de cada uno.
/// Con un rango se toma el mayor. "Cada 5 minutos" no es una espera.
List<int> stepTimers(String step) {
  double value(String s) =>
      s == '½' ? 0.5 : _numberWords[s] ?? double.parse(s.replaceAll(',', '.'));
  final s = step.toLowerCase();
  final out = <int>[];
  for (final m in _timeRe.allMatches(s)) {
    if (s.substring(0, m.start).trimRight().endsWith('cada')) continue;
    final double minutes;
    if (m.namedGroup('half') != null) {
      minutes = 30;
    } else if (m.namedGroup('quarters') != null) {
      minutes = 45;
    } else if (m.namedGroup('quarter') != null) {
      minutes = 15;
    } else if (m.namedGroup('bare') case final b?) {
      minutes = b.endsWith('media') ? 90 : 75;
    } else {
      final n = value(m.group(_valueGroup)!);
      minutes = m.namedGroup('h') == null
          ? n
          : n * 60 +
                switch (m.namedGroup('extra')) {
                  'media' => 30,
                  'cuarto' => 15,
                  _ => double.parse(m.namedGroup('hm') ?? '0'),
                };
    }
    if (minutes.round() > 0) out.add(minutes.round());
  }
  return out;
}

/// Grupo del número principal en [_timeRe]: tras los cuatro con nombre y el
/// principio del rango.
const _valueGroup = 6;

final _amountOfRe = RegExp(
  r'(?<!\bde\s)(?<![\d.,])(\d+(?:[.,]\d+)?)\s*'
  r'(kg|gramos?|gr|g|ml|cl|dl|litros?|l|cucharadas?|cucharaditas?|tazas?|vasos?)'
  r'(?=\s+de\s)',
  caseSensitive: false,
);

/// El paso con sus cantidades multiplicadas por [factor], para que diga lo
/// mismo que la lista de ingredientes al cambiar las raciones. Solo toca
/// "200 g de arroz"; no "filetes de 150 g" ni "lata de 400 g de tomate".
String scaleStepAmounts(String step, double factor) {
  if ((factor - 1).abs() < 0.001) return step;
  return step.replaceAllMapped(_amountOfRe, (m) {
    var n = double.parse(m[1]!.replaceAll(',', '.')) * factor;
    final unit = m[2]!;
    final fine = RegExp(r'^(g|gr|gramos?|ml)$', caseSensitive: false);
    if (fine.hasMatch(unit)) n = n >= 20 ? (n / 5).round() * 5 : n;
    if (unit.length < 4) return '${kitchenNumber(n)} $unit';
    final one = unit.endsWith('s') ? unit.substring(0, unit.length - 1) : unit;
    return '${kitchenNumber(n)} ${n > 1 ? '${one}s' : one}';
  });
}
