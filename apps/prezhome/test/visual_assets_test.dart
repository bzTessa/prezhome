import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/add_recipe_chooser.dart';
import 'package:prezhome/home_info_screen.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/month_wins.dart';
import 'package:prezhome/widgets/month_wins_card.dart';

Widget _wrapTest(Widget child, {Size size = const Size(400, 800)}) =>
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('es'),
      home: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: true),
        child: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );

void main() {
  group('Visual illustration PNG assets', () {
    const pngSignature = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];
    const generated512 = [
      'casa_wifi',
      'casa_contactos',
      'casa_electrodomesticos',
      'casa_notas',
      'ilust_ticket',
      'ilust_cuentas',
      'ilust_plan_semana',
      'ilust_foto_plato',
      'vacio_diario',
      'ilust_ahorro',
      'ilust_tanda',
      'ilust_envases',
    ];
    const allChecked = [...generated512, 'vacio_compra', 'vacio_despensa'];

    test('all 14 illustration PNGs exist and have valid PNG headers', () {
      for (final name in allChecked) {
        final file = File('assets/images/$name.png');
        expect(file.existsSync(), isTrue, reason: 'Missing $name.png');
        final bytes = file.readAsBytesSync();
        expect(
          bytes.length,
          greaterThan(24),
          reason: '$name.png unexpectedly small',
        );
        expect(
          bytes.sublist(0, 8),
          pngSignature,
          reason: '$name.png invalid PNG signature',
        );
      }
    });

    test('the 12 new illustrations are normalized to 512x512 RGBA', () {
      for (final name in generated512) {
        final bytes = File('assets/images/$name.png').readAsBytesSync();
        final data = ByteData.sublistView(bytes);
        final width = data.getUint32(16);
        final height = data.getUint32(20);
        final colorType = bytes[25];
        expect(width, 512, reason: '$name.png width');
        expect(height, 512, reason: '$name.png height');
        expect(colorType, 6, reason: '$name.png colorType should be RGBA (6)');
      }
    });

    test('homeInfoIllustration maps each kind to its existing asset', () {
      final expected = {
        'wifi': 'assets/images/casa_wifi.png',
        'contact': 'assets/images/casa_contactos.png',
        'appliance': 'assets/images/casa_electrodomesticos.png',
        'note': 'assets/images/casa_notas.png',
        'other': 'assets/images/casa_notas.png',
      };
      for (final entry in expected.entries) {
        final asset = homeInfoIllustration(entry.key);
        expect(asset, entry.value);
        expect(File(asset).existsSync(), isTrue);
      }
    });
  });

  group('Visual widgets', () {
    testWidgets('MonthWinsCard renders pastel metric tiles cleanly at 320px', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        _wrapTest(
          const MonthWinsCard(
            wins: MonthWins(
              rescued: 4,
              thrown: 1,
              thrownLastMonth: 3,
              mealsAtHome: 12,
              tasksDone: 9,
            ),
          ),
          size: const Size(320, 640),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('9'), findsOneWidget);
    });

    testWidgets('AddRecipeChooser renders header illustration and options', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(360, 760));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        _wrapTest(const AddRecipeChooser(), size: const Size(360, 760)),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(Image), findsOneWidget);
    });
  });
}
