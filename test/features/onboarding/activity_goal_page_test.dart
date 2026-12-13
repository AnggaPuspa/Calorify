import 'package:calorify/features/onboarding/onboarding.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('hitung target awal memakai sedang dan turunkan berat', (
    tester,
  ) async {
    final choice = await _choose(tester);

    expect(choice.activity, ActivityLevel.moderate);
    expect(choice.goal, CalorieGoal.loseWeight);
  });

  testWidgets('pilihan yang diketuk ikut terkirim', (tester) async {
    final choice = await _choose(
      tester,
      beforeCalculate: () async {
        await tester.tap(find.text('Ringan (1,375)'));
        await tester.pump();
        await tester.ensureVisible(find.text('Pertahankan'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Pertahankan'));
        await tester.pump();
      },
    );

    expect(choice.activity, ActivityLevel.light);
    expect(choice.goal, CalorieGoal.maintainWeight);
  });
}

Future<({ActivityLevel activity, CalorieGoal goal})> _choose(
  WidgetTester tester, {
  Future<void> Function()? beforeCalculate,
}) async {
  ActivityLevel? activity;
  CalorieGoal? goal;
  await tester.pumpWidget(
    MaterialApp(
      home: ActivityGoalPage(
        onBack: () {},
        onCalculate: (nextActivity, nextGoal) {
          activity = nextActivity;
          goal = nextGoal;
        },
      ),
    ),
  );

  await beforeCalculate?.call();
  await tester.tap(find.text('Hitung target'));
  await tester.pump();

  return (activity: activity!, goal: goal!);
}
