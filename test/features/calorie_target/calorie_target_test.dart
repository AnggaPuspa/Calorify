import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final calculator = CalorieTargetCalculator();

  test('pria 20 tahun, 170 cm, 65 kg, aktivitas sedang', () {
    final result = calculator.calculate(_male());

    expect(result.basalMetabolicRate, 1617.5);
    expect(result.totalDailyEnergyExpenditure, 2507);
    expect(result.calorieTarget, 2007);
  });

  test('wanita 20 tahun, 155 cm, 48 kg, aktivitas jarang', () {
    final result = calculator.calculate(_femaleRare());

    expect(result.basalMetabolicRate, 1187.75);
    expect(result.totalDailyEnergyExpenditure, 1425);
    expect(result.calorieTarget, minCaloriesFemale);
  });

  test('target turun berat pria tidak boleh di bawah 1500', () {
    final result = calculator.calculate(
      _male(activityLevel: ActivityLevel.rare),
    );

    expect(result.totalDailyEnergyExpenditure, 1941);
    expect(result.calorieTarget, minCaloriesMale);
  });

  test('menjaga memakai TDEE, naik berat menambah 500', () {
    final maintain = calculator.calculate(
      _male(goal: CalorieGoal.maintainWeight),
    );
    final gain = calculator.calculate(_male(goal: CalorieGoal.gainWeight));

    expect(maintain.calorieTarget, 2507);
    expect(gain.calorieTarget, 3007);
  });

  test('batas aman hanya berlaku untuk tujuan turun berat', () {
    final maintain = calculator.calculate(_smallFemale());
    final loss = calculator.calculate(
      _smallFemale(goal: CalorieGoal.loseWeight),
    );

    expect(maintain.calorieTarget, 857);
    expect(loss.calorieTarget, minCaloriesFemale);
  });

  test('faktor aktivitas ringan dan berat ikut dibulatkan', () {
    final light = totalDailyEnergyExpenditure(
      _male(activityLevel: ActivityLevel.light),
    );
    final heavy = totalDailyEnergyExpenditure(
      _male(activityLevel: ActivityLevel.heavy),
    );

    expect(light, 2224);
    expect(heavy, 2790);
  });
}

BodyProfile _male({
  ActivityLevel activityLevel = ActivityLevel.moderate,
  CalorieGoal goal = CalorieGoal.loseWeight,
}) {
  return BodyProfile(
    sex: Sex.male,
    ageYears: 20,
    heightCm: 170,
    weightKg: 65,
    activityLevel: activityLevel,
    goal: goal,
  );
}

BodyProfile _femaleRare() {
  return BodyProfile(
    sex: Sex.female,
    ageYears: 20,
    heightCm: 155,
    weightKg: 48,
    activityLevel: ActivityLevel.rare,
    goal: CalorieGoal.loseWeight,
  );
}

BodyProfile _smallFemale({CalorieGoal goal = CalorieGoal.maintainWeight}) {
  return BodyProfile(
    sex: Sex.female,
    ageYears: 80,
    heightCm: 140,
    weightKg: 40,
    activityLevel: ActivityLevel.rare,
    goal: goal,
  );
}
