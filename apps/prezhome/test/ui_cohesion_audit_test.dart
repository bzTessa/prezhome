import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/theme/app_section.dart';
import 'package:prezhome/theme/app_theme.dart';
import 'package:prezhome/utils/quick_capture.dart';
import 'package:prezhome/widgets/shopping/shopping_parts.dart';
import 'package:prezhome/widgets/warm_tab_header.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('es'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(body: child),
);

void main() {
  group('Paleta unificada y cabeceras', () {
    test('todas las secciones comparten la misma paleta editorial', () {
      final prevDark = AppColors.dark;
      try {
        AppColors.dark = false;
        final hoy = SectionColors.of(AppSection.hoy);
        for (final s in AppSection.values) {
          final c = SectionColors.of(s);
          expect(c.color, hoy.color);
          expect(c.tint, hoy.tint);
          expect(c.navFill, hoy.navFill);
        }
        AppColors.dark = true;
        final darkHoy = SectionColors.of(AppSection.hoy);
        for (final s in AppSection.values) {
          expect(SectionColors.of(s).color, darkHoy.color);
        }
      } finally {
        AppColors.dark = prevDark;
      }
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

  group('Compra: acceso directo a ticket y comparar sin truncar', () {
    testWidgets('muestra el botón Ticket incluso con done == 0', (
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

      expect(find.text('Ticket'), findsOneWidget);
      expect(find.text('Comparar'), findsOneWidget);
      await tester.tap(find.text('Ticket'));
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
