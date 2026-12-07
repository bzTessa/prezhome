import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/person_avatars.dart';
import 'package:prezhome/widgets/person_avatar.dart';

Widget _app(Widget child) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('es'),
  home: Scaffold(body: child),
);

void main() {
  test('cada dibujo del catálogo tiene su imagen', () {
    for (final k in PersonAvatars.catalog) {
      expect(File(PersonAvatars.asset(k)).existsSync(), isTrue, reason: k);
    }
  });

  test('sin dibujo guardado no hay clave', () {
    expect(PersonAvatars.keyFor(null), isNull);
    expect(PersonAvatars.keyFor('nadie'), isNull);
  });

  testWidgets('sin dibujo se ve la inicial', (tester) async {
    await tester.pumpWidget(_app(const PersonAvatar(name: 'leo')));
    expect(find.text('L'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets('con dibujo se ve la imagen', (tester) async {
    await tester.pumpWidget(
      _app(const PersonAvatar(name: 'Leo', avatarKey: 'zorro')),
    );
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('el selector devuelve el dibujo elegido o la inicial', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390 * 3, 1200 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    AvatarChoice? got;
    await tester.pumpWidget(
      _app(
        SingleChildScrollView(
          child: AvatarPickerContent(
            name: 'Leo',
            current: 'oso',
            onDone: (c) => got = c,
          ),
        ),
      ),
    );
    expect(find.text('Elige el dibujo de Leo'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('conejo'));
    await tester.tap(find.text('Guardar'));
    expect(got?.key, 'conejo');

    await tester.tap(find.bySemanticsLabel(RegExp('^Inicial')));
    await tester.tap(find.text('Guardar'));
    expect(got?.key, isNull);
  });
}
