import 'package:calorify/features/profile/profile.dart';

import 'basal_metabolic_rate.dart';
import 'calorie_target_for.dart';
import 'daily_energy_expenditure.dart';

class CalorieTargetResult {
  const CalorieTargetResult({
    required this.basalMetabolicRate,
    required this.totalDailyEnergyExpenditure,
    required this.calorieTarget,
    this.targetBeforeFloor,
  });

  final double basalMetabolicRate;
  final int totalDailyEnergyExpenditure;
  final int calorieTarget;

  /// Target turun berat sebelum dinaikkan ke batas minimum. Null kalau tidak kena batas.
  final int? targetBeforeFloor;
}

class CalorieTargetCalculator {
  CalorieTargetResult calculate(BodyProfile profile) {
    return CalorieTargetResult(
      basalMetabolicRate: basalMetabolicRate(profile),
      totalDailyEnergyExpenditure: totalDailyEnergyExpenditure(profile),
      calorieTarget: calorieTargetFor(profile),
      targetBeforeFloor: targetBeforeLossFloor(profile),
    );
  }
}
