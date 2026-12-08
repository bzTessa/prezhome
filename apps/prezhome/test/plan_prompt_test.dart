import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/plan_prompt.dart';

void main() {
  test('sin plan hoy, solo se invita a planificar hoy', () {
    expect(
      planPromptFor(
        todayPlanned: false,
        tomorrowPlanned: false,
        nextWeekPlanned: false,
      ),
      PlanPrompt.today,
    );
  });

  test('con hoy pero sin mañana, la invitación es para mañana', () {
    expect(
      planPromptFor(
        todayPlanned: true,
        tomorrowPlanned: false,
        nextWeekPlanned: false,
      ),
      PlanPrompt.tomorrow,
    );
  });

  test('la semana que viene solo cuando hoy y mañana están', () {
    expect(
      planPromptFor(
        todayPlanned: true,
        tomorrowPlanned: true,
        nextWeekPlanned: false,
      ),
      PlanPrompt.nextWeek,
    );
  });

  test('antes del viernes no se mira la semana que viene', () {
    expect(
      planPromptFor(todayPlanned: true, tomorrowPlanned: true),
      PlanPrompt.none,
    );
  });
}
