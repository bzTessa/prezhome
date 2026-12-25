import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prezhome/cook_mode_screen.dart';
import 'package:prezhome/theme/app_theme.dart';
import 'package:prezhome/widgets/cook_look.dart';

void main() {
  // La letra del modo cocina, cargada antes: si llega a mitad, repinta.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final w in [FontWeight.w500, FontWeight.w700, FontWeight.w800]) {
      cookText(16, weight: w);
    }
    await GoogleFonts.pendingFonts();
  });

  setUp(() => AppColors.warm = false);
  tearDown(() => AppColors.warm = true);

  testWidgets('temporizador en el botón principal y «¡A comer!» al terminar', (
    tester,
  ) async {
    AppColors.warm = true;
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    bool? result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await Navigator.of(context).push<bool>(
                MaterialPageRoute(
                  builder: (_) => CookModeScreen(
                    title: 'Lentejas',
                    steps: [CookStep.fromText('Cuece 30 minutos.')],
                    ingredients: const [],
                  ),
                ),
              );
            },
            child: const Text('abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Paso 1 de 1'), findsOneWidget);
    expect(find.text('Poner 30 min'), findsOneWidget);
    await tester.tap(find.byTooltip('Terminar'));
    await tester.pumpAndSettle();
    expect(find.text('¡A comer!'), findsOneWidget);
    await tester.tap(find.text('Apuntarlo y descontar de casa'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('avanza paso a paso, ofrece temporizador y termina', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: CookModeScreen(
          title: 'Lentejas',
          steps: [
            CookStep.fromText('Pica la cebolla.'),
            CookStep.fromText('Cuece 30 minutos.'),
          ],
          ingredients: ['200 g lentejas', '1 cebolla'],
        ),
      ),
    );

    // Primero, los ingredientes a mano: tocar uno lo da por listo.
    expect(find.text('Antes de empezar'), findsOneWidget);
    expect(find.text('0 de 2 listos'), findsOneWidget);
    await tester.tap(find.text('Cebolla'));
    await tester.pump();
    expect(find.text('1 de 2 listos'), findsOneWidget);
    await tester.tap(find.text('Empezar a cocinar'));
    await tester.pumpAndSettle();

    expect(find.text('Paso 1 de 2'), findsOneWidget);
    expect(find.text('Siguiente'), findsOneWidget);
    // El paso enseña su ingrediente con la cantidad, ya marcado.
    expect(find.text('Cebolla'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('1 de 2 listos'), findsNothing);
    expect(find.textContaining('Poner'), findsNothing);

    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('Paso 2 de 2'), findsOneWidget);
    expect(find.text('30 min'), findsOneWidget);
    expect(find.byTooltip('Terminar'), findsOneWidget);

    await tester.tap(find.text('Poner 30 min'));
    await tester.pump();
    expect(find.text('30:00'), findsOneWidget);
    await tester.tap(find.byTooltip('Parar'));
    await tester.pump();
    expect(find.byTooltip('Parar'), findsNothing);

    await tester.tap(find.byTooltip('Ingredientes'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 2 listos'), findsOneWidget);
    expect(find.text('200 g lentejas'), findsOneWidget);
    await tester.tap(find.text('200 g lentejas'));
    await tester.pump();
    final tile = tester.widget<CheckboxListTile>(
      find.widgetWithText(CheckboxListTile, '200 g lentejas'),
    );
    expect(tile.value, isTrue);
    expect(find.text('2 de 2 listos'), findsOneWidget);
  });

  testWidgets('en tanda lleva varios temporizadores a la vez', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: CookModeScreen(
          title: 'Cocina en tanda',
          steps: [
            CookStep(
              'Enciende el horno para lasaña',
              note: 'Horno · lasaña',
              timers: [40],
            ),
            CookStep('Lava el arroz', note: 'arroz · Mientras tanto'),
            CookStep(
              'Enciende la olla para arroz',
              note: 'Olla · arroz',
              timers: [18],
            ),
          ],
          ingredients: [],
        ),
      ),
    );

    expect(find.text('Horno'), findsOneWidget); // la nota, en etiquetas
    expect(find.text('lasaña'), findsOneWidget);
    expect(find.text('Lava el arroz'), findsNothing);
    await tester.tap(find.text('Poner 40 min'));
    await tester.pumpAndSettle();
    // Mientras se hace solo, se ve qué adelantar.
    expect(find.text('Lava el arroz'), findsOneWidget);
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Poner 18 min'));
    await tester.pumpAndSettle();

    expect(find.text('Parar'), findsOneWidget); // el del horno, arriba
    expect(find.byTooltip('Parar'), findsOneWidget); // el del paso
    expect(find.text('18:00'), findsOneWidget);
    expect(find.text('40:00'), findsOneWidget);
    await tester.tap(find.text('Parar'));
    await tester.pump();
    expect(find.text('40:00'), findsNothing);
    expect(find.text('18:00'), findsOneWidget);
  });

  testWidgets('la lista de pasos salta al que se toca', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: CookModeScreen(
          title: 'Arroz',
          steps: [
            CookStep.fromText('Lava el arroz.'),
            CookStep.fromText('Sofríe el ajo.'),
            CookStep.fromText('Cuece 18 minutos.'),
          ],
          ingredients: const [],
        ),
      ),
    );

    expect(find.text('Paso 1 de 3'), findsOneWidget);
    await tester.tap(find.text('Paso 1 de 3'));
    await tester.pumpAndSettle();
    expect(find.text('Todos los pasos'), findsOneWidget);
    await tester.tap(find.text('Cuece 18 minutos.').last);
    await tester.pumpAndSettle();
    expect(find.text('Paso 3 de 3'), findsOneWidget);
    expect(find.text('Poner 18 min'), findsOneWidget);
  });

  testWidgets('dos tiempos en un paso, minutos ajustables y +1 min', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: CookModeScreen(
          title: 'Arroz',
          steps: [CookStep.fromText('Sofríe 5 minutos y cuece 18 minutos.')],
          ingredients: const [],
        ),
      ),
    );
    expect(find.text('5 min'), findsOneWidget);
    expect(find.text('18 min'), findsOneWidget);
    await tester.tap(find.byTooltip('Más tiempo').first);
    await tester.pump();
    expect(find.text('6 min'), findsOneWidget);
    await tester.tap(find.byTooltip('Iniciar').first);
    await tester.pump();
    expect(find.text('6:00'), findsNothing);
    expect(find.text('06:00'), findsOneWidget);
    await tester.tap(find.text('+1 min'));
    await tester.pump();
    expect(find.text('07:00'), findsOneWidget);
    // El otro sigue sin empezar.
    expect(find.byTooltip('Iniciar'), findsOneWidget);
    await tester.tap(find.byTooltip('Parar'));
    await tester.pump();
  });

  testWidgets(
    'tenerlo a mano no es haberlo echado, y la cantidad sale una vez',
    (tester) async {
      tester.view.physicalSize = const Size(400, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: CookModeScreen(
            title: 'Tortilla',
            steps: [
              CookStep.fromText('Fríe la patata.'),
              CookStep.fromText('Escurre la patata.'),
            ],
            ingredients: const ['500 g de patata'],
          ),
        ),
      );
      await tester.tap(find.text('Patata'));
      await tester.tap(find.text('Empezar a cocinar'));
      await tester.pumpAndSettle();
      expect(find.text('500 g'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsNothing);
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle();
      expect(find.text('500 g'), findsNothing);
      expect(find.text('Patata'), findsOneWidget);
    },
  );

  testWidgets('con letra muy grande y un paso largo no se corta nada', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      MaterialApp(
        home: CookModeScreen(
          title: 'Arroz',
          steps: [
            CookStep.fromText(
              '${'Remueve el arroz con el caldo caliente. ' * 6}'
              'Cuece 18 minutos.',
            ),
          ],
          ingredients: const [
            '300 g de arroz',
            '2 cucharadas soperas de aceite de oliva',
            '1 l de caldo',
          ],
        ),
      ),
    );
    await tester.tap(find.text('Empezar a cocinar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Poner 18 min'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('18:00'), findsOneWidget);
  });

  test('el gesto proyecta su impulso y avanza como mucho un paso', () {
    // Arrastre corto y lento: vuelve al paso en el que estaba.
    expect(CookStepPhysics.targetPage(1.1 * 400, 50, 400), 1);
    // Mismo arrastre lanzado con fuerza: pasa al siguiente.
    expect(CookStepPhysics.targetPage(1.1 * 400, 800, 400), 2);
    // Un lanzamiento enorme no se salta pasos.
    expect(CookStepPhysics.targetPage(1.1 * 400, 20000, 400), 2);
    // Hacia atrás.
    expect(CookStepPhysics.targetPage(0.9 * 400, -800, 400), 0);
  });
}
