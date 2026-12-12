import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('menolak umur, tinggi, dan berat yang bukan positif', () {
    expect(() => _profile(ageYears: 0), throwsFormatException);
    expect(() => _profile(heightCm: 0), throwsFormatException);
    expect(() => _profile(weightKg: -1), throwsFormatException);
    expect(() => _profile(heightCm: double.nan), throwsFormatException);
  });

  test('copyWith mengganti berat dan tetap menolak berat nol', () {
    final profile = _profile();
    final updated = profile.copyWith(weightKg: 64);

    expect(updated.weightKg, 64);
    expect(updated.ageYears, profile.ageYears);
    expect(() => profile.copyWith(weightKg: 0), throwsFormatException);
  });
}

BodyProfile _profile({
  int ageYears = 20,
  double heightCm = 170,
  double weightKg = 65,
}) {
  return BodyProfile(
    sex: Sex.male,
    ageYears: ageYears,
    heightCm: heightCm,
    weightKg: weightKg,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}
