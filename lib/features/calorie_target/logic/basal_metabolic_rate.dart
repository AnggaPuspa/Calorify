import 'package:calorify/features/profile/profile.dart';

import 'calorie_factors.dart';

// Brief menampilkan BMR 1.617,5, jadi hasil ini tidak dibulatkan.
double basalMetabolicRate(BodyProfile profile) {
  validateBodyProfile(profile);
  final resting =
      weightKgFactor * profile.weightKg +
      heightCmFactor * profile.heightCm -
      ageYearFactor * profile.ageYears;
  if (profile.sex == Sex.male) return resting + maleBmrOffset;
  return resting - femaleBmrOffset;
}
