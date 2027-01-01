import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/models/food_log_entry.dart';
import 'package:prezhome/theme/app_theme.dart';
import 'package:prezhome/utils/usual_foods.dart';
import 'package:prezhome/widgets/big_top.dart';
import 'package:prezhome/widgets/home/warm_today.dart';
import 'package:prezhome/widgets/photo_mosaic.dart';

FoodLogEntry _e(String name, double? kcal, {String? recipe}) => FoodLogEntry(
  userId: 'u',
  logDate: DateTime(2027, 1, 13),
  name: name,
  calories: kcal,
  recipeId: recipe,
);

Widget _app(Widget child, {double scale = 1}) => MaterialApp(
  locale: const Locale('es'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(
    body: MediaQuery.withClampedTextScaling(
      minScaleFactor: scale,
      maxScaleFactor: scale,
      child: SingleChildScrollView(child: child),
    ),
  ),
);

void main() {
  group('usualFoods', () {
    test('solo lo repetido, de más a menos veces y con lo último apuntado', () {
      final out = usualFoods([
        _e('Café', 95),
        _e('Lentejas', 420, recipe: 'r1'),
        _e('café ', 90),
        _e('Lentejas de casa', 210, recipe: 'r1'),
        _e('Café', 90),
        _e('Pizza', 800),
      ]);
      expect([for (final e in out) e.name], ['Café', 'Lentejas']);
      expect(out.first.calories, 95);
    });

    test('sin calorías o sin nombre no se ofrece', () {
      expect(
        usualFoods([_e('Agua', 0), _e('Agua', 0), _e('', 90), _e('', 90)]),
        isEmpty,
      );
    });
  });

  for (final scale in [1.0, 1.6]) {
    testWidgets('el mosaico cabe a 360 con 1 a 6 fotos y letra x$scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (var n = 1; n <= 6; n++) {
        await tester.pumpWidget(
          _app(
            Padding(
              padding: const EdgeInsets.all(20),
              child: PhotoMosaic(
                tiles: [
                  for (var i = 0; i < n; i++)
                    PhotoTile(
                      title: 'Ensalada con queso y nueces $i',
                      caption: 'Merienda, 310 kcal',
                    ),
                ],
              ),
            ),
            scale: scale,
          ),
        );
        expect(tester.takeException(), isNull, reason: '$n fotos');
        expect(find.textContaining('Ensalada'), findsNWidgets(n));
      }
    });
  }

  testWidgets('el número grande cabe con letra grande y sin dibujos', (
    tester,
  ) async {
    AppColors.sober = true;
    addTearDown(() => AppColors.sober = false);
    await tester.pumpWidget(
      _app(
        BigTopNumber(
          value: 12472,
          formatter: (v) => '${v.round()}',
          label: 'kcal te quedan hoy',
          progress: 1.4,
          planned: 0.3,
          caption: '590 de 2.062 kcal',
        ),
        scale: 2,
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('12472'), findsOneWidget);
  });

  testWidgets('los siete días de la semana caben en un hueco estrecho', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        SizedBox(
          width: 180,
          child: WeekDots(days: List.filled(7, true), todayIndex: 2),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
