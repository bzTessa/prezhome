import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/l10n.dart';
import 'package:prezhome/widgets/shopping/shopping_parts.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: child,
    ),
  ),
);

void main() {
  testWidgets('el campo rápido envía el texto, se vacía y no envía vacíos', (
    tester,
  ) async {
    final sent = <String>[];
    await tester.pumpWidget(
      _host(ShoppingQuickAddBar(onSubmit: sent.add, onMore: () {})),
    );

    await tester.enterText(find.byType(TextField), '   ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(sent, isEmpty);

    await tester.enterText(find.byType(TextField), '2 kg tomates');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(sent, ['2 kg tomates']);
    expect(find.text('2 kg tomates'), findsNothing);
  });

  testWidgets('el botón + añade el texto escrito y es no-op si está vacío', (
    tester,
  ) async {
    final sent = <String>[];
    await tester.pumpWidget(
      _host(ShoppingQuickAddBar(onSubmit: sent.add, onMore: () {})),
    );

    // Vacío: el + no añade nada.
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(sent, isEmpty);

    // Con texto: el + añade igual que pulsar Intro y limpia el campo.
    await tester.enterText(find.byType(TextField), 'cerveza');
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(sent, ['cerveza']);
    expect(find.text('cerveza'), findsNothing);
  });

  testWidgets(
    'el menú ··· ofrece acciones con nombre (buscar / con detalles)',
    (tester) async {
      var searched = '';
      var moreTaps = 0;
      await tester.pumpWidget(
        _host(
          ShoppingQuickAddBar(
            onSubmit: (_) {},
            onMore: () => moreTaps++,
            onSearch: (t) => searched = t,
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.more_horiz_rounded));
      await tester.pumpAndSettle();
      // Acciones claras con su nombre, no un formulario sin contexto.
      expect(find.text('Buscar en el súper'), findsOneWidget);
      expect(find.text('Añadir con detalles'), findsOneWidget);

      await tester.tap(find.text('Añadir con detalles'));
      await tester.pumpAndSettle();
      expect(moreTaps, 1);

      // El buscador del menú usa el texto escrito.
      await tester.enterText(find.byType(TextField), 'leche');
      await tester.tap(find.byIcon(Icons.more_horiz_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Buscar en el súper'));
      await tester.pumpAndSettle();
      expect(searched, 'leche');
    },
  );

  testWidgets('la fila marca al tocar y muestra la cantidad', (tester) async {
    var toggles = 0;
    await tester.pumpWidget(
      _host(
        ShoppingItemTile(
          name: 'Tomates',
          quantityLabel: '2 kg',
          checked: false,
          onToggle: () => toggles++,
        ),
      ),
    );
    expect(find.text('2 kg'), findsOneWidget);
    await tester.tap(find.text('Tomates'));
    expect(toggles, 1);
  });

  testWidgets('la fila compacta muestra píldora y se expande al tocarla', (
    tester,
  ) async {
    var expanded = false;
    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) => _host(
          ShoppingItemTile(
            name: 'Espinacas',
            quantity: 300,
            unit: 'g',
            quantityLabel: '300 g',
            checked: false,
            compactQuantity: true,
            quantityExpanded: expanded,
            onQuantityTap: () => setState(() => expanded = true),
            onQuantityChanged: (_) {},
            onToggle: () {},
          ),
        ),
      ),
    );
    expect(find.bySemanticsLabel('Más'), findsNothing);
    await tester.tap(find.text('300 g'));
    await tester.pump();
    expect(expanded, isTrue);
    expect(find.bySemanticsLabel('Más'), findsOneWidget);
  });

  testWidgets('la sección pliega y despliega sus filas', (tester) async {
    var expanded = true;
    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) => _host(
          ShoppingSection(
            title: 'Verduras',
            count: 1,
            expanded: expanded,
            onToggle: () => setState(() => expanded = !expanded),
            children: [
              ShoppingItemTile(
                name: 'Tomates',
                checked: false,
                onToggle: () {},
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Tomates'), findsOneWidget);
    expect(find.text('Verduras'), findsOneWidget);

    await tester.tap(find.text('Verduras'));
    await tester.pumpAndSettle();
    expect(find.text('Tomates'), findsNothing);
  });

  testWidgets('la cabecera resume progreso y coste', (tester) async {
    await tester.pumpWidget(
      _host(
        ShoppingSummaryHeader(
          listName: 'Lista principal',
          pending: 3,
          done: 1,
          estimate: 12.4,
          unpriced: 2,
          onTapList: () {},
          onGenerate: () {},
          onOptions: () {},
        ),
      ),
    );
    expect(find.text('1/4'), findsOneWidget);
    expect(find.text('≈ 12,40\u00A0€'), findsOneWidget);
    expect(find.text('2 sin precio'), findsOneWidget);
    expect(find.byType(CartProgressBar), findsOneWidget);
  });

  testWidgets('la cabecera sale en inglés con el móvil en inglés', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: ShoppingSummaryHeader(
            listName: 'Main list',
            pending: 3,
            done: 1,
            onTapList: () {},
            onGenerate: () {},
            onOptions: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('More options'), findsOneWidget);
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    expect(find.text('List options'), findsOneWidget);
  });

  testWidgets('sin foto, las tarjetas son solo texto y más bajas', (
    tester,
  ) async {
    Future<double> tileHeight(Widget? photo) async {
      await tester.pumpWidget(
        _host(
          SizedBox(
            width: 170,
            height: photo == null ? null : 220,
            child: ShoppingGridTile(
              name: 'Sal',
              quantityLabel: '1 ud',
              price: '≈ 0,50 €',
              checked: false,
              onToggle: () {},
              photo: photo,
            ),
          ),
        ),
      );
      return tester.getSize(find.byType(ShoppingGridTile)).height;
    }

    final withPhoto = await tileHeight(const ColoredBox(color: Colors.red));
    final compact = await tileHeight(null);
    expect(find.text('Sal'), findsOneWidget);
    expect(find.text('≈ 0,50 €'), findsOneWidget);
    expect(compact, lessThan(withPhoto / 2));

    await tester.pumpWidget(
      _host(
        SuggestionCard(
          name: 'Leche',
          price: '1,05 €',
          added: false,
          onAdd: () {},
        ),
      ),
    );
    expect(find.text('Leche'), findsOneWidget);
    expect(tester.getSize(find.byType(SuggestionCard)).height, lessThan(90));
  });

  testWidgets('las sugerencias en rejilla llenan su celda sin desbordar', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      _host(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final n in ['Leche', 'Pan de molde integral', 'Huevos'])
                Expanded(
                  child: SuggestionCard(
                    expand: true,
                    name: n,
                    price: '1,05 €',
                    added: false,
                    onAdd: () {},
                    photo: const ColoredBox(color: Colors.red),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final cards = find.byType(SuggestionCard);
    expect(cards, findsNWidgets(3));
    // 360 - 32 de márgenes, repartido entre 3.
    expect(tester.getSize(cards.first).width, closeTo(328 / 3, 1));
  });
}
