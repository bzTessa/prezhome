import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/models/home_person.dart';
import 'package:prezhome/models/peques_guide.dart';
import 'package:prezhome/peques_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final today = DateTime(2026, 12, 7);

HomePerson born(int y, int m, [AgeGroup g = AgeGroup.baby]) =>
    HomePerson(name: 'X', group: g, birthDate: DateTime(y, m));

void main() {
  test('bebé de 4 meses: solo leche y todo lo de antes del año', () {
    final r = PequesGuide.rulesFor(born(2026, 8), today);
    expect(r, contains(PequesRule.milkOnly));
    expect(r, containsAll([PequesRule.honey, PequesRule.leafy]));
  });

  test('bebé de 9 meses: ya no lo de solo leche, sí la miel', () {
    final r = PequesGuide.rulesFor(born(2026, 3), today);
    expect(r, isNot(contains(PequesRule.milkOnly)));
    expect(r, contains(PequesRule.honey));
    expect(r, contains(PequesRule.bigFish));
  });

  test('a los 2 años: frutos secos y uvas, ya no la miel', () {
    final r = PequesGuide.rulesFor(born(2024, 10), today);
    expect(r, isNot(contains(PequesRule.honey)));
    expect(r, containsAll([PequesRule.nuts, PequesRule.roundFood]));
    expect(r, contains(PequesRule.bigFish));
  });

  test('a los 7 años: solo el límite del pescado grande', () {
    final r = PequesGuide.rulesFor(born(2019, 7, AgeGroup.child), today);
    expect(r, [PequesRule.bigFishLimit]);
  });

  test('bebé sin fecha: avisos de antes del año, por si acaso', () {
    final r = PequesGuide.rulesFor(
      const HomePerson(name: 'X', group: AgeGroup.baby),
      today,
    );
    expect(r, contains(PequesRule.honey));
    expect(r, isNot(contains(PequesRule.milkOnly)));
  });

  test(
    'bebés, niños y adolescentes son peques; alimentos y pañales hasta los 3',
    () {
      final people = [
        born(2026, 3),
        born(2019, 7, AgeGroup.child),
        const HomePerson(name: 'Ana', group: AgeGroup.adult),
        born(2011, 5, AgeGroup.teen),
      ];
      final kids = PequesGuide.kidsOf(people, today);
      expect(kids.length, 3);
      expect(kids.last.groupOn(today), AgeGroup.teen);
      expect(PequesGuide.showsFoods(kids[0], today), isTrue);
      expect(PequesGuide.showsBabyItems(kids[1], today), isFalse);
      expect(PequesGuide.triedCount({'egg': '2026-12-01', 'old': 'x'}), 1);
    },
  );

  testWidgets('la ficha enseña avisos, alimentos y cosas del bebé', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(
      () => Supabase.initialize(url: 'http://127.0.0.1:9', publishableKey: 'k'),
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PequesScreen(
          homeId: 'h',
          kids: [
            HomePerson(
              name: 'Lucía',
              group: AgeGroup.baby,
              birthDate: DateTime.now().subtract(const Duration(days: 280)),
            ),
            const HomePerson(name: 'Pau', group: AgeGroup.child),
          ],
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Ojo a su edad'), findsOneWidget);
    expect(find.text('Nada de miel antes del año.'), findsOneWidget);
    expect(find.textContaining('pediatra'), findsWidgets);
    expect(find.textContaining('Alimentos nuevos'), findsOneWidget);
    // Una fila por grupo; los alimentos, en su hoja.
    expect(find.text('Alérgenos'), findsOneWidget);
    expect(find.text('Leche de fórmula'), findsOneWidget);
    await tester.tap(find.text('Frutas'));
    await tester.pumpAndSettle();
    expect(find.text('Plátano'), findsOneWidget);
    await tester.tap(find.text('Listo'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pau'));
    await tester.pump();
    expect(find.textContaining('Alimentos nuevos'), findsNothing);
    expect(find.textContaining('50 g a la semana'), findsOneWidget);
  });
}
