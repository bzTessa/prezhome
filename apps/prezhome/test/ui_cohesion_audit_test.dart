import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/theme/app_section.dart';
import 'package:prezhome/theme/app_theme.dart';
import 'package:prezhome/utils/quick_capture.dart';
import 'package:prezhome/widgets/freeze_dish_sheet.dart';
import 'package:prezhome/widgets/home/warm_today.dart';
import 'package:prezhome/widgets/shopping/shopping_parts.dart';
import 'package:prezhome/widgets/warm_tab_header.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('es'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(body: child),
);

void main() {
  group('Paleta curada y cabeceras', () {
    test(
      'cada sección tiene su color editorial distinto en claro y oscuro',
      () {
        final prevDark = AppColors.dark;
        try {
          for (final dark in [false, true]) {
            AppColors.dark = dark;
            final colors = {
              for (final s in AppSection.values) SectionColors.of(s).color,
            };
            final tints = {
              for (final s in AppSection.values) SectionColors.of(s).tint,
            };
            final navFills = {
              for (final s in AppSection.values) SectionColors.of(s).navFill,
            };
            expect(colors.length, AppSection.values.length);
            expect(tints.length, AppSection.values.length);
            expect(navFills.length, AppSection.values.length);
          }
        } finally {
          AppColors.dark = prevDark;
        }
      },
    );

    testWidgets(
      'WarmMealHero usa tarjeta clara de papel y acción en tinta, como toda la app',
      (tester) async {
        var opened = 0;
        await tester.pumpWidget(
          _app(
            SingleChildScrollView(
              child: WarmMealHero(
                tag: 'HOY · COMIDA · 14:00',
                title: 'Garbanzos salteados',
                subtitle: '15 min · 1 ración',
                mealType: 'lunch',
                actionLabel: 'Cocinar ahora',
                onOpen: () => opened++,
                onNotCooking: () {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final cardMaterial = tester
            .widgetList<Material>(find.byType(Material))
            .firstWhere((m) => m.shape is RoundedRectangleBorder);
        expect(cardMaterial.color, AppColors.card);

        final btn = tester.widget<FilledButton>(find.byType(FilledButton));
        // Dirección «tranquila»: el color de sección no pinta botones.
        final bg = btn.style?.backgroundColor?.resolve({});
        expect(bg, isNot(SectionColors.of(AppSection.comida).color));

        await tester.tap(find.text('Cocinar ahora'));
        expect(opened, 1);
      },
    );

    testWidgets(
      'WarmTiles(grid: true) muestra 2×2 fichas y el badge centrado',
      (tester) async {
        await tester.pumpWidget(
          _app(
            SingleChildScrollView(
              child: WarmTiles(
                grid: true,
                tiles: const [
                  WarmTileData(
                    label: 'Por comprar',
                    value: '21',
                    tone: WarmTileTone.compra,
                    icon: Icons.shopping_cart_outlined,
                  ),
                  WarmTileData(
                    label: 'Gástalo ya',
                    value: '1',
                    sub: '1 producto caducado',
                    tone: WarmTileTone.compra,
                    alert: true,
                  ),
                  WarmTileData(
                    label: 'Tareas pendientes',
                    value: '6',
                    tone: WarmTileTone.casa,
                  ),
                  WarmTileData(
                    label: 'Mañana',
                    value: 'Café',
                    number: false,
                    tone: WarmTileTone.comida,
                  ),
                  WarmTileData(
                    label: 'Extra',
                    value: '3',
                    tone: WarmTileTone.hoy,
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Por comprar'), findsOneWidget);
        expect(find.text('Gástalo ya'), findsOneWidget);
        expect(find.text('1'), findsOneWidget);
        expect(find.text('Extra'), findsOneWidget);
      },
    );

    testWidgets('pickDishToFreeze filtra platos al escribir en el buscador', (
      tester,
    ) async {
      final recipes = [
        Recipe(id: '1', homeId: 'h', title: 'Lentejas estofadas', servings: 4),
        Recipe(id: '2', homeId: 'h', title: 'Pollo al horno', servings: 2),
      ];
      Recipe? picked;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (ctx) => TextButton(
              onPressed: () async =>
                  picked = await pickDishToFreeze(ctx, recipes),
              child: const Text('Abrir'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      expect(find.text('Lentejas estofadas'), findsOneWidget);
      expect(find.text('Pollo al horno'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'pollo');
      await tester.pumpAndSettle();

      expect(find.text('Lentejas estofadas'), findsNothing);
      expect(find.text('Pollo al horno'), findsOneWidget);

      await tester.tap(find.text('Pollo al horno'));
      await tester.pumpAndSettle();
      expect(picked?.id, '2');
    });

    testWidgets('WarmTabHeader oculta la lupa cuando showSearch es false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const WarmTabHeader(title: 'Comida', showSearch: false)),
      );
      expect(find.byIcon(Icons.search_rounded), findsNothing);

      await tester.pumpWidget(
        _app(const WarmTabHeader(title: 'Comida', showSearch: true)),
      );
      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    });
  });

  group('Compra: una fila y el resto en «⋯»', () {
    testWidgets('Ticket y Comparar están en el menú incluso con done == 0', (
      tester,
    ) async {
      var scanned = 0;
      await tester.pumpWidget(
        _app(
          ShoppingSummaryHeader(
            listName: 'Lista principal',
            pending: 4,
            done: 0,
            onTapList: () {},
            onGenerate: () {},
            onOptions: () {},
            onCompare: () {},
            onScanTicket: () => scanned++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Estoy en la tienda'), findsNothing);
      expect(find.text('Ticket'), findsNothing);
      await tester.tap(find.byTooltip('Más opciones'));
      await tester.pumpAndSettle();
      expect(find.text('Ticket'), findsOneWidget);
      expect(find.text('Comparar'), findsOneWidget);
      await tester.tap(find.text('Ticket'));
      await tester.pumpAndSettle();
      expect(scanned, 1);
    });
  });

  group('Botón + global: destino y atajo contextual', () {
    test('elige el destino según pestaña y subpestaña', () {
      expect(
        defaultCaptureTargetFor(tabName: 'inicio'),
        CaptureTarget.shopping,
      );
      expect(
        defaultCaptureTargetFor(tabName: 'comidas', subTab: 0),
        CaptureTarget.shopping,
      );
      expect(
        defaultCaptureTargetFor(tabName: 'compra', subTab: 0),
        CaptureTarget.shopping,
      );
      expect(
        defaultCaptureTargetFor(tabName: 'compra', subTab: 1),
        CaptureTarget.pantry,
      );
      expect(defaultCaptureTargetFor(tabName: 'tareas'), CaptureTarget.task);
    });

    test('destaca el atajo útil según la pestaña activa', () {
      expect(
        preferredShortcutFor(tabName: 'comidas', subTab: 1),
        QuickCaptureShortcut.recipe,
      );
      expect(
        preferredShortcutFor(tabName: 'comidas', subTab: 2),
        QuickCaptureShortcut.meal,
      );
      expect(
        preferredShortcutFor(tabName: 'compra', subTab: 0),
        QuickCaptureShortcut.ticket,
      );
      expect(
        preferredShortcutFor(tabName: 'compra', subTab: 1),
        QuickCaptureShortcut.barcode,
      );
      expect(preferredShortcutFor(tabName: 'inicio'), isNull);
    });
  });
}
