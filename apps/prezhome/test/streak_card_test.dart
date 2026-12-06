import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/house_week.dart';
import 'package:prezhome/services/streak.dart';
import 'package:prezhome/theme/app_theme.dart';
import 'package:prezhome/widgets/home/warm_today.dart';
import 'package:prezhome/widgets/streak_card.dart';

void main() {
  testWidgets('StreakCard mantiene la vista estable durante refresh', (
    tester,
  ) async {
    // La racha con número es del estilo clásico.
    AppColors.warm = false;
    addTearDown(() => AppColors.warm = true);
    final key = GlobalKey<StreakCardState>();
    var calls = 0;
    Completer<Streak?>? pending;

    Future<Streak?> load() {
      calls++;
      if (calls == 1) {
        return Future.value(const Streak(days: 4, doneToday: true));
      }
      pending = Completer<Streak?>();
      return pending!.future;
    }

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: Scaffold(
          body: StreakCard(key: key, loader: load),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('4/7'), findsOneWidget);
    final initialHeight = tester.getSize(find.byType(StreakCard)).height;
    expect(initialHeight, greaterThan(40));

    unawaited(key.currentState!.refresh());
    await tester.pump();

    expect(find.text('4/7'), findsOneWidget);
    expect(tester.getSize(find.byType(StreakCard)).height, initialHeight);

    pending!.complete(const Streak(days: 5, doneToday: true));
    await tester.pumpAndSettle();
    expect(find.text('5/7'), findsOneWidget);
  });

  testWidgets('En Cocina cálida enseña la semana de la casa', (tester) async {
    final week = HouseWeek.count({
      DateTime(2026, 10, 19, 9),
      DateTime(2026, 10, 20, 9),
    }, DateTime(2026, 10, 21, 18));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: Scaffold(body: StreakCard(weekLoader: () async => week)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Semana de la casa'), findsOneWidget);
    expect(find.text('2 de 7'), findsOneWidget);
    expect(find.byType(WeekDots), findsOneWidget);
  });
}
