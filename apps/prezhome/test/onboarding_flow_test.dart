import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/l10n.dart';
import 'package:prezhome/onboarding/onboarding_flow.dart';
import 'package:prezhome/theme/theme_preference.dart';
import 'package:prezhome/widgets/miau_character.dart';
import 'package:prezhome/widgets/tactile_button.dart';

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.tap(find.text(text));
  // Deja terminar la transición entre pantallas (la saliente se retira en el
  // fotograma siguiente al fin de la animación).
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump();
}

void main() {
  testWidgets('recorre el cuestionario hasta el perfil de hogar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: OnboardingFlow()));
    await tester.pump(const Duration(milliseconds: 400));

    await _tapText(tester, 'Comenzar');
    expect(find.text('¿Quién vive en casa?'), findsOneWidget);
    expect(find.text('Tú'), findsOneWidget);
    // Añade a una niña con su año de nacimiento.
    await _tapText(tester, 'Añadir a alguien');
    await tester.enterText(find.byType(TextField), 'Ana');
    await tester.pump();
    await _tapText(tester, 'Niño o niña');
    await _tapText(tester, 'Guardar');
    expect(find.text('Ana'), findsOneWidget);
    expect(find.text('Niño o niña · 6 años'), findsOneWidget);
    await _tapText(tester, 'Continuar');

    expect(find.text('¿Qué quieres quitarte de la cabeza?'), findsOneWidget);
    // Sin respuesta no se puede continuar.
    final continueBtn = find.widgetWithText(
      TactileButton,
      'Elige al menos una',
    );
    expect(tester.widget<TactileButton>(continueBtn).onPressed, isNull);
    await _tapText(tester, 'La compra');
    await _tapText(tester, 'Tareas del hogar');
    // El estilo se elige aquí mismo y se aplica al momento.
    expect(ThemePreference.drawings.value, isFalse);
    await _tapText(tester, 'Con dibujos');
    expect(ThemePreference.drawings.value, isTrue);
    await _tapText(tester, 'Sobria');
    expect(ThemePreference.drawings.value, isFalse);
    await _tapText(tester, 'Continuar (2)');

    await _tapText(tester, 'Cada día');
    await _tapText(tester, 'Continuar');

    expect(
      find.text('¿Hay algo que no se pueda comer en casa?'),
      findsOneWidget,
    );
    expect(find.text('Comemos de todo'), findsOneWidget);
    await _tapText(tester, 'Gluten (celiaquía)');
    await _tapText(tester, 'Continuar (1)');

    expect(find.text('¿Dónde compras?'), findsOneWidget);
    await _tapText(tester, 'Mercadona');
    await _tapText(tester, 'Ver mi hogar');

    expect(find.text('Tu perfil de hogar'), findsOneWidget);
    expect(find.text('La familia'), findsOneWidget);
    expect(find.text('Carga mental hoy'), findsOneWidget);
    // Solo las dos barras: sin porcentaje inventado (Tessa, 2026-12-12).
    expect(find.text('Con PrezHome'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is Text && RegExp(r'^-\d+%$').hasMatch(w.data ?? ''),
      ),
      findsNothing,
    );
    expect(find.text('Así queda tu casa'), findsOneWidget);
    expect(find.text('2 personas'), findsOneWidget);
    expect(find.text('Mercadona'), findsOneWidget);
    expect(
      tester.widget<MiauCharacter>(find.byType(MiauCharacter)).mood,
      MiauMood.celebrating,
    );
    // Cambiar una línea del resumen vuelve al resumen al continuar.
    await _tapText(tester, '2 personas');
    expect(find.text('¿Quién vive en casa?'), findsOneWidget);
    await _tapText(tester, 'Continuar');
    expect(find.text('Tu perfil de hogar'), findsOneWidget);
    expect(find.text('Crear mi cuenta'), findsOneWidget);
    await _tapText(tester, 'Crear mi cuenta');
    expect(find.text('La familia'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sale en el idioma del móvil (inglés)', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: OnboardingFlow(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));

    await _tapText(tester, 'Get started');
    expect(find.text('Who lives at home?'), findsOneWidget);
    expect(find.text('You'), findsOneWidget);
  });

  testWidgets(
    'permite cambiar país de súper, enseña resumen y volver atrás desde el resultado',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        const MaterialApp(home: OnboardingFlow(initialPage: 5)),
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Mercadona'), findsOneWidget);
      await _tapText(tester, 'España');
      await _tapText(tester, 'Deutschland');

      expect(find.text('REWE'), findsOneWidget);
      await _tapText(tester, 'REWE');
      await _tapText(tester, 'Ver mi hogar');

      expect(find.text('Así queda tu casa'), findsOneWidget);
      expect(find.text('Solo yo'), findsOneWidget);
      expect(find.text('REWE'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('¿Dónde compras?'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'la bienvenida usa cuadrícula visual sin carrusel deslizante y cambia la pose del gato',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: OnboardingFlow()));
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PageView), findsNothing);
      expect(
        tester.widget<MiauCharacter>(find.byType(MiauCharacter)).mood,
        MiauMood.greeting,
      );

      await tester.tap(find.text('Qué comemos'));
      await tester.pump(const Duration(milliseconds: 250));
      expect(
        tester.widget<MiauCharacter>(find.byType(MiauCharacter)).mood,
        MiauMood.cooking,
      );
      expect(find.text('Plan de comidas y recetas'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('en el resumen, tocar una línea vuelve a su pregunta', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(home: OnboardingFlow(initialPage: 6)),
    );
    await tester.pump(const Duration(milliseconds: 400));

    // Lo más común ya viene marcado.
    expect(find.text('Horno y microondas'), findsOneWidget);
    await _tapText(tester, 'Comemos de todo');
    expect(
      find.text('¿Hay algo que no se pueda comer en casa?'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('tras crear la casa empieza en las preguntas y acaba sin login', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var done = false;

    await tester.pumpWidget(
      MaterialApp(home: OnboardingFlow.afterSignIn(onDone: () => done = true)),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('¿Quién vive en casa?'), findsOneWidget);
    expect(find.text('Comenzar'), findsNothing);
    expect(done, isFalse);
  });
}
