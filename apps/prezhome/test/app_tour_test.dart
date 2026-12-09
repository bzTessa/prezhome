import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/app_tour.dart';
import 'package:prezhome/services/local_store.dart';
import 'package:prezhome/services/offline_provider.dart';
import 'package:prezhome/services/offline_repository.dart';
import 'package:prezhome/widgets/app_tour_card.dart';

class _Offline implements RemoteSender {
  @override
  Future<void> sendInsert(String t, Map<String, dynamic> p) async => throw 'x';
  @override
  Future<void> sendUpdate(String t, Map<String, dynamic> p, String id) async =>
      throw 'x';
  @override
  Future<void> sendDelete(String t, String id) async => throw 'x';
  @override
  Future<List<Map<String, dynamic>>> fetch(String t) async => throw 'x';
}

const _stops = [
  TourStop(image: 'assets/images/hoy_manana.png', title: 'Uno', body: 'a'),
  TourStop(image: 'assets/images/onb_compra.png', title: 'Dos', body: 'b'),
];

void main() {
  setUp(() {
    OfflineProvider.instance.configureForTest(
      store: InMemoryLocalStore(),
      sender: _Offline(),
    );
  });

  test('el tour se recuerda como visto', () async {
    expect(await AppTour.seen(), isFalse);
    await AppTour.markSeen();
    expect(await AppTour.seen(), isTrue);
  });

  Future<void> pump(
    WidgetTester tester,
    int index, {
    required List<String> log,
  }) => tester.pumpWidget(
    MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: AppTourLayer(
          stops: _stops,
          index: index,
          onNext: () => log.add('next'),
          onBack: () => log.add('back'),
          onSkip: () => log.add('skip'),
        ),
      ),
    ),
  );

  testWidgets('se avanza con botones y se puede saltar', (tester) async {
    final log = <String>[];
    await pump(tester, 0, log: log);
    expect(find.text('Uno'), findsOneWidget);
    expect(find.text('1/2'), findsOneWidget);
    await tester.tap(find.text('Siguiente'));
    await tester.tap(find.text('Saltar'));
    expect(log, ['next', 'skip']);

    log.clear();
    await pump(tester, 1, log: log);
    await tester.pumpAndSettle();
    expect(find.text('2/2'), findsOneWidget);
    expect(find.text('Saltar'), findsNothing);
    await tester.tap(find.text('Atrás'));
    await tester.tap(find.text('Empezar'));
    expect(log, ['back', 'next']);
  });

  testWidgets('parada intermedia ofrece tanto Atrás como Saltar', (
    tester,
  ) async {
    final log = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: AppTourLayer(
            stops: const [
              ..._stops,
              TourStop(
                image: 'assets/images/onb_hogar.png',
                title: 'Tres',
                body: 'c',
              ),
            ],
            index: 1,
            onNext: () => log.add('next'),
            onBack: () => log.add('back'),
            onSkip: () => log.add('skip'),
          ),
        ),
      ),
    );
    expect(find.text('2/3'), findsOneWidget);
    await tester.tap(find.text('Saltar'));
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    expect(log, ['skip', 'back']);
  });
}
