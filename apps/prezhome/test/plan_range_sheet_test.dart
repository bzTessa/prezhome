import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/widgets/shopping/plan_range_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Elige los días y recuerda la elección', (tester) async {
    SharedPreferences.setMockInitialValues({});
    int? picked;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async => picked = await showPlanRangeSheet(context),
              child: const Text('Abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Toda la semana'), findsOneWidget);
    await tester.tap(find.text('Los próximos 3 días'));
    await tester.pumpAndSettle();
    expect(picked, 3);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('shop_plan_days'), 3);
  });
}
