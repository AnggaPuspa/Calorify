import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 12);

  test('target 2007 sudah makan 1500, sisa 507', () {
    final target = CalorieTargetCalculator().calculate(_male()).calorieTarget;
    final log = MealLog()
      ..add(_meal(id: 'pagi', calories: 1000, eatenOn: today))
      ..add(_meal(id: 'siang', calories: 500, eatenOn: today));

    expect(target, 2007);
    expect(log.remainingOn(today, target), 507);
  });

  test('makanan hari lain tidak mengurangi sisa hari ini', () {
    final log = MealLog()
      ..add(_meal(id: 'hari-ini', calories: 400, eatenOn: today))
      ..add(_meal(id: 'besok', calories: 900, eatenOn: DateTime(2026, 12, 13)));

    expect(log.totalCaloriesOn(today), 400);
    expect(log.remainingOn(today, 2007), 1607);
  });

  test('jam berbeda di tanggal yang sama tetap satu hari', () {
    final log = MealLog()
      ..add(_meal(id: 'pagi', calories: 300, eatenOn: today))
      ..add(
        _meal(
          id: 'malam',
          calories: 200,
          eatenOn: DateTime(2026, 12, 12, 23, 59),
        ),
      );

    expect(log.mealsOn(today), hasLength(2));
    expect(log.totalCaloriesOn(today), 500);
  });

  test('sisa boleh negatif kalau kalori makanan melebihi target', () {
    expect(remainingCalories(calorieTarget: 2007, eatenCalories: 2100), -93);
  });

  test('menolak nama kosong, kalori negatif, dan id ganda', () {
    final log = MealLog()
      ..add(_meal(id: 'nasi', calories: 100, eatenOn: today));

    expect(
      () => MealEntry(
        id: ' ',
        name: '   ',
        calories: 10,
        eatenOn: today,
        session: MealSession.lunch,
      ),
      throwsFormatException,
    );
    expect(
      () => _meal(id: 'buruk', calories: -1, eatenOn: today),
      throwsFormatException,
    );
    expect(
      () => log.add(_meal(id: 'nasi', calories: 50, eatenOn: today)),
      throwsFormatException,
    );
  });
}

MealEntry _meal({
  required String id,
  required int calories,
  required DateTime eatenOn,
}) {
  return MealEntry(
    id: id,
    name: 'Nasi',
    calories: calories,
    eatenOn: eatenOn,
    session: MealSession.lunch,
  );
}

BodyProfile _male() {
  return BodyProfile(
    sex: Sex.male,
    ageYears: 20,
    heightCm: 170,
    weightKg: 65,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}
