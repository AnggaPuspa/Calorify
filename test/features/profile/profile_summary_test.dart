import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('pria sedang tidak kena batas minimum', () {
    final summary = summarizeProfile(_male());

    expect(summary.targetText, '2.007');
    expect(summary.bmrText, '1.617,5');
    expect(summary.tdeeText, '2.507');
    expect(summary.sexLabel, 'Pria');
    expect(summary.bodyLabel, '20 th · 170 cm · 65 kg');
    expect(summary.activityLabel, 'Sedang (1,55)');
    expect(summary.goalLabel, 'Turunkan berat');
    expect(summary.floorNote, isNull);
  });

  test('wanita jarang menampilkan batas 1.200', () {
    final summary = summarizeProfile(_femaleRare());

    expect(summary.targetText, '1.200');
    expect(summary.bmrText, '1.187,8');
    expect(summary.tdeeText, '1.425');
    expect(summary.sexLabel, 'Wanita');
    expect(summary.bodyLabel, '20 th · 155 cm · 48 kg');
    expect(summary.activityLabel, 'Jarang (1,2)');
    expect(summary.floorNote, 'Target awal 925 · Batas minimum 1.200 kkal');
  });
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
