import 'activity_level.dart';
import 'calorie_goal.dart';
import 'sex.dart';

void validateBodyProfile(BodyProfile profile) {
  if (profile.ageYears <= 0) {
    throw FormatException(
      'Umur ${profile.ageYears} tidak valid. Diharapkan bilangan bulat tahun > 0.',
    );
  }
  if (!_isPositiveFinite(profile.heightCm)) {
    throw FormatException(
      'Tinggi ${profile.heightCm} tidak valid. Diharapkan angka sentimeter > 0.',
    );
  }
  if (!_isPositiveFinite(profile.weightKg)) {
    throw FormatException(
      'Berat ${profile.weightKg} tidak valid. Diharapkan angka kilogram > 0.',
    );
  }
}

bool _isPositiveFinite(double value) {
  if (value.isNaN || value.isInfinite) return false;
  return value > 0;
}

class BodyProfile {
  BodyProfile({
    required this.sex,
    required this.ageYears,
    required this.heightCm,
    required this.weightKg,
    required this.activityLevel,
    required this.goal,
  }) {
    validateBodyProfile(this);
  }

  final Sex sex;
  final int ageYears;
  final double heightCm;
  final double weightKg;
  final ActivityLevel activityLevel;
  final CalorieGoal goal;

  BodyProfile copyWith({
    Sex? sex,
    int? ageYears,
    double? heightCm,
    double? weightKg,
    ActivityLevel? activityLevel,
    CalorieGoal? goal,
  }) {
    return BodyProfile(
      sex: sex ?? this.sex,
      ageYears: ageYears ?? this.ageYears,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      activityLevel: activityLevel ?? this.activityLevel,
      goal: goal ?? this.goal,
    );
  }
}
