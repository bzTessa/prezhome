import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/first_steps.dart';
import 'package:prezhome/services/local_store.dart';
import 'package:prezhome/services/offline_provider.dart';
import 'package:prezhome/services/offline_repository.dart';
import 'package:prezhome/widgets/home/first_steps_card.dart';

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

void main() {
  setUp(() {
    OfflineProvider.instance.configureForTest(
      store: InMemoryLocalStore(),
      sender: _Offline(),
    );
    FirstSteps.state.value = null;
  });

  test('invitar solo cuando hay alguien más con quien compartir', () {
    expect(const FirstStepsState().steps.length, 3);
    expect(
      const FirstStepsState(withInvite: true).steps.last,
      FirstStep.invite,
    );
  });

  test('con tareas elegidas, un paso para ponerlas antes de invitar', () {
    const state = FirstStepsState(withInvite: true, withTasks: true);
    expect(state.steps, [
      FirstStep.plan,
      FirstStep.list,
      FirstStep.pantry,
      FirstStep.tasks,
      FirstStep.invite,
    ]);
    expect(FirstStepsState.decode(state.encode())!.withTasks, isTrue);
  });

  test('sin objetivo de comidas omite el paso de plan y se serializa', () {
    const state = FirstStepsState(withInvite: false, withPlan: false);
    expect(state.steps, [FirstStep.list, FirstStep.pantry]);
    final decoded = FirstStepsState.decode(state.encode());
    expect(decoded, isNotNull);
    expect(decoded!.withPlan, isFalse);
    expect(decoded.steps, [FirstStep.list, FirstStep.pantry]);
  });

  test('se guarda, se tacha y se cierra al acabar', () async {
    await FirstSteps.start(withInvite: false);
    await FirstSteps.mark(FirstStep.plan);
    await FirstSteps.mark(FirstStep.plan);
    expect(FirstSteps.state.value!.doneCount, 1);

    FirstSteps.state.value = null;
    await FirstSteps.load();
    expect(FirstSteps.state.value!.done, {FirstStep.plan});

    await FirstSteps.mark(FirstStep.list);
    await FirstSteps.mark(FirstStep.pantry);
    expect(FirstSteps.state.value!.showCard, isFalse);
  });

  test('cada pista sale una sola vez y nunca a cuentas de antes', () async {
    expect(await FirstSteps.takeHint('compra'), isFalse);
    await FirstSteps.start(withInvite: false);
    expect(await FirstSteps.takeHint('compra'), isTrue);
    expect(await FirstSteps.takeHint('compra'), isFalse);
    expect(await FirstSteps.takeHint('tareas'), isTrue);
    await FirstSteps.dismiss();
    expect(await FirstSteps.takeHint('comidas'), isFalse);
  });

  testWidgets('la tarjeta tacha pasos, lleva a cada uno y se puede cerrar', (
    tester,
  ) async {
    FirstStep? opened;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: FirstStepsCard(onOpen: (s) => opened = s)),
      ),
    );
    expect(find.text('Primeros pasos'), findsNothing);

    await tester.runAsync(() => FirstSteps.start(withInvite: true));
    await tester.pumpAndSettle();
    expect(find.text('Primeros pasos'), findsOneWidget);
    expect(find.text('0 de 4'), findsOneWidget);

    await tester.runAsync(() => FirstSteps.mark(FirstStep.plan));
    await tester.pumpAndSettle();
    expect(find.text('1 de 4'), findsOneWidget);

    await tester.tap(find.text('Invita a quien vive contigo'));
    expect(opened, FirstStep.invite);

    await tester.tap(find.byTooltip('Ocultar'));
    await tester.pumpAndSettle();
    expect(find.text('Primeros pasos'), findsNothing);
  });
}
