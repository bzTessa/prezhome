import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/widgets/animations/celebrate.dart';
import 'package:prezhome/widgets/animations/confetti.dart';

void main() {
  Widget harness({
    required void Function(BuildContext) onTap,
    bool disableAnimations = false,
  }) {
    return MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => onTap(context),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('Celebrate.check muestra +N y se autodestruye al terminar', (
    tester,
  ) async {
    await tester.pumpWidget(
      harness(onTap: (c) => Celebrate.check(c, points: 15)),
    );
    await tester.tap(find.text('go'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('+15'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('+15'), findsNothing);
  });

  testWidgets('Celebrate.show lanza confeti y se autodestruye al terminar', (
    tester,
  ) async {
    await tester.pumpWidget(harness(onTap: (c) => Celebrate.show(c)));
    await tester.tap(find.text('go'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(ConfettiBurst), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.byType(ConfettiBurst), findsNothing);
  });

  testWidgets('respeta reducir movimiento sin montar overlays', (tester) async {
    await tester.pumpWidget(
      harness(
        disableAnimations: true,
        onTap: (c) {
          Celebrate.check(c, points: 10);
          Celebrate.show(c);
        },
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('+10'), findsNothing);
    expect(find.byType(ConfettiBurst), findsNothing);
  });
}
