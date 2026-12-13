import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/profile/logic/body_profile.dart';
import 'package:calorify/shared/format/format.dart';

import 'profile_labels.dart';

class ProfileSummary {
  const ProfileSummary({
    required this.targetText,
    required this.bmrText,
    required this.tdeeText,
    required this.sexLabel,
    required this.bodyLabel,
    required this.activityLabel,
    required this.goalLabel,
    this.floorNote,
  });

  final String targetText;
  final String bmrText;
  final String tdeeText;
  final String sexLabel;
  final String bodyLabel;
  final String activityLabel;
  final String goalLabel;
  final String? floorNote;
}

ProfileSummary summarizeProfile(BodyProfile profile) {
  final result = CalorieTargetCalculator().calculate(profile);
  return ProfileSummary(
    targetText: formatEnergyNumber(result.calorieTarget),
    bmrText: formatEnergyNumber(_oneDecimal(result.basalMetabolicRate)),
    tdeeText: formatEnergyNumber(result.totalDailyEnergyExpenditure),
    sexLabel: sexLabel(profile.sex),
    bodyLabel: bodyDataLabel(profile),
    activityLabel: activityLevelLabel(profile.activityLevel),
    goalLabel: calorieGoalLabel(profile.goal),
    floorNote: _floorNote(result),
  );
}

double _oneDecimal(double value) {
  return (value * 10).round() / 10;
}

String? _floorNote(CalorieTargetResult result) {
  final before = result.targetBeforeFloor;
  if (before == null) return null;
  final start = formatEnergyNumber(before);
  final floor = formatEnergyNumber(result.calorieTarget);
  return 'Target awal $start · Batas minimum $floor kkal';
}
