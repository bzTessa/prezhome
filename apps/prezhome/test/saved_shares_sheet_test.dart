import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/share_inbox.dart';
import 'package:prezhome/widgets/saved_shares_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('lista lo guardado, quita y devuelve la que se importa', (
    tester,
  ) async {
    const tiktok = 'Mira https://vm.tiktok.com/ZNabc/';
    const yt = 'https://youtu.be/xyz';
    SharedPreferences.setMockInitialValues({
      'share.pending': [tiktok, yt],
    });
    String? picked;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                picked = await showSavedSharesSheet(context, [tiktok, yt]),
            child: const Text('abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Recetas que guardaste'), findsOneWidget);
    expect(find.text('TikTok'), findsOneWidget);
    expect(find.text('YouTube'), findsOneWidget);

    await tester.tap(find.byTooltip('Quitar').last);
    await tester.pumpAndSettle();
    expect(find.text('YouTube'), findsNothing);
    final left = await tester.runAsync(pendingShares);
    expect(left, [tiktok]);

    await tester.tap(find.text('Importar'));
    await tester.pumpAndSettle();
    expect(picked, tiktok);
  });
}
