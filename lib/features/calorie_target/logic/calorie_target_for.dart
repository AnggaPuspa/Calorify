import 'package:calorify/features/profile/profile.dart';

import 'calorie_factors.dart';
import 'daily_energy_expenditure.dart';

int calorieTargetFor(BodyProfile profile) {
  final adjusted = _rawTarget(profile);
  final floor = _lossFloor(profile);
  if (floor == null || adjusted >= floor) return adjusted;
  return floor;
}

int? targetBeforeLossFloor(BodyProfile profile) {
  final floor = _lossFloor(profile);
  if (floor == null) return null;
  final adjusted = _rawTarget(profile);
  if (adjusted >= floor) return null;
  return adjusted;
}

int _rawTarget(BodyProfile profile) {
  return _adjustedForGoal(profile.goal, totalDailyEnergyExpenditure(profile));
}

int? _lossFloor(BodyProfile profile) {
  if (profile.goal != CalorieGoal.loseWeight) return null;
  if (profile.sex == Sex.female) return minCaloriesFemale;
  return minCaloriesMale;
}

int _adjustedForGoal(CalorieGoal goal, int expenditure) {
  if (goal == CalorieGoal.loseWeight) return expenditure - weightLossDeficit;
  if (goal == CalorieGoal.gainWeight) return expenditure + weightGainSurplus;
  return expenditure;
}
