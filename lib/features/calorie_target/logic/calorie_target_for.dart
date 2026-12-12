import 'package:calorify/features/profile/profile.dart';

import 'calorie_factors.dart';
import 'daily_energy_expenditure.dart';

int calorieTargetFor(BodyProfile profile) {
  final expenditure = totalDailyEnergyExpenditure(profile);
  final adjusted = _adjustedForGoal(profile.goal, expenditure);
  if (profile.goal != CalorieGoal.loseWeight) return adjusted;
  return _clampLossTarget(profile.sex, adjusted);
}

int _adjustedForGoal(CalorieGoal goal, int expenditure) {
  if (goal == CalorieGoal.loseWeight) return expenditure - weightLossDeficit;
  if (goal == CalorieGoal.gainWeight) return expenditure + weightGainSurplus;
  return expenditure;
}

int _clampLossTarget(Sex sex, int target) {
  final minimum = sex == Sex.female ? minCaloriesFemale : minCaloriesMale;
  if (target >= minimum) return target;
  return minimum;
}
