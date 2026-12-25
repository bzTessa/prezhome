import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/services/cook_pantry_memory.dart';
import 'package:prezhome/services/pantry_usage.dart';
import 'package:prezhome/widgets/post_cook_sheet.dart';

Recipe _recipe() => Recipe(
  id: 'rec-1',
  homeId: 'h',
  title: 'Pollo al horno',
  servings: 4,
  freezable: true,
);

Widget _wrap(Widget child) => MaterialApp(
  locale: const Locale('es'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(body: child),
);

void main() {
  testWidgets(
    'con ingredientes: permite descontar y repartir raciones a nevera y congelador',
    (tester) async {
      PostCookChoice? chosen;
      var called = false;
      final uses = [
        PantryUse(
          InventoryItem(
            id: '1',
            homeId: 'h',
            name: 'Pechuga de pollo',
            category: 'Nevera',
            quantity: 1,
            unit: 'kg',
          ),
          600,
          unit: 'g',
        ),
      ];

      await tester.pumpWidget(
        _wrap(
          PostCookSheetContent(
            recipe: _recipe(),
            servingsCooked: 4,
            rows: [for (final u in uses) CookPantryRow(u)],
            onDone: (c) {
              called = true;
              chosen = c;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final toggle = tester.widget<SwitchListTile>(find.byType(SwitchListTile));
      expect(toggle.value, isTrue);

      await tester.tap(find.byKey(const ValueKey('post-cook-fridge-plus')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('post-cook-fridge-plus')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('post-cook-freezer-plus')));
      await tester.pump();

      await tester.tap(find.text('Guardar en En casa'));
      await tester.pump();

      expect(called, isTrue);
      expect(chosen, isNotNull);
      expect(chosen!.deductPantry, isTrue);
      expect(chosen!.fridgeServings, 2);
      expect(chosen!.freezerServings, 1);
    },
  );

  testWidgets(
    'sin ingredientes ni sobras: botón Listo cierra devolviendo null',
    (tester) async {
      PostCookChoice? chosen = const PostCookChoice(
        deductPantry: true,
        fridgeServings: 1,
        freezerServings: 1,
      );
      var called = false;

      await tester.pumpWidget(
        _wrap(
          PostCookSheetContent(
            recipe: _recipe(),
            servingsCooked: 2,
            rows: const [],
            onDone: (c) {
              called = true;
              chosen = c;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('No hay ingredientes que descontar en En casa.'),
        findsOneWidget,
      );
      expect(find.text('Listo'), findsOneWidget);

      await tester.tap(find.text('Listo'));
      await tester.pump();

      expect(called, isTrue);
      expect(chosen, isNotNull);
      expect(chosen!.hasAction, isFalse);
    },
  );

  testWidgets('sin diario no se ofrece apuntarlo', (tester) async {
    await tester.pumpWidget(
      _wrap(
        PostCookSheetContent(
          recipe: _recipe(),
          servingsCooked: 4,
          rows: const [],
          onDone: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('post-cook-diary')), findsNothing);
  });

  testWidgets('con diario: apuntar solo eso cambia el botón y lo devuelve', (
    tester,
  ) async {
    PostCookChoice? chosen;
    await tester.pumpWidget(
      _wrap(
        PostCookSheetContent(
          recipe: _recipe(),
          servingsCooked: 4,
          rows: const [],
          diaryKcal: 450,
          onDone: (c) => chosen = c,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('450 kcal'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('post-cook-diary')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apuntar en mi diario').last);
    await tester.pump();
    expect(chosen?.logToDiary, isTrue);
    expect(chosen?.deductPantry, isFalse);
  });

  testWidgets('se puede cambiar lo que sale de la despensa y quitar algo', (
    tester,
  ) async {
    PostCookChoice? chosen;
    InventoryItem item(String id, String name, double q) => InventoryItem(
      id: id,
      homeId: 'h',
      name: name,
      category: 'Despensa',
      quantity: q,
      unit: 'unidades',
    );
    await tester.pumpWidget(
      _wrap(
        PostCookSheetContent(
          recipe: _recipe(),
          servingsCooked: 4,
          rows: [
            CookPantryRow(PantryUse(item('h1', 'Huevos', 12), 2)),
            CookPantryRow(PantryUse(item('c1', 'Cebolla', 3), 1)),
          ],
          onDone: (c) => chosen = c,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('−2 unidades'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('post-cook-plus-h1')));
    await tester.pump();
    expect(find.text('−3 unidades'), findsOneWidget);
    expect(find.textContaining('La próxima vez'), findsOneWidget);

    await tester.tap(find.text('Cebolla'));
    await tester.pump();
    expect(find.text('No se toca'), findsOneWidget);

    await tester.tap(find.text('Guardar en En casa'));
    await tester.pump();
    expect(chosen!.uses.map((u) => (u.item.id, u.used)), [('h1', 3.0)]);
    expect(chosen!.rows.length, 2);
  });
}
