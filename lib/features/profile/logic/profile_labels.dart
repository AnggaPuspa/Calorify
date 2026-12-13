import 'package:calorify/shared/format/format.dart';

import 'activity_level.dart';
import 'body_profile.dart';
import 'calorie_goal.dart';
import 'sex.dart';

String sexLabel(Sex sex) {
  if (sex == Sex.male) return 'Pria';
  return 'Wanita';
}

String bodyDataLabel(BodyProfile profile) {
  final age = '${profile.ageYears} th';
  final height = '${_amount(profile.heightCm)} cm';
  final weight = '${_amount(profile.weightKg)} kg';
  return '$age · $height · $weight';
}

String activityLevelLabel(ActivityLevel level) {
  if (level == ActivityLevel.rare) return 'Jarang (1,2)';
  if (level == ActivityLevel.light) return 'Ringan (1,375)';
  if (level == ActivityLevel.moderate) return 'Sedang (1,55)';
  return 'Berat (1,725)';
}

String calorieGoalLabel(CalorieGoal goal) {
  if (goal == CalorieGoal.loseWeight) return 'Turunkan berat';
  if (goal == CalorieGoal.maintainWeight) return 'Pertahankan berat';
  return 'Naikkan berat';
}

String _amount(double value) {
  if (value == value.roundToDouble()) return '${value.round()}';
  return formatEnergyNumber(value);
}
