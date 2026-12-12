import 'package:calorify/features/profile/profile.dart';

import 'basal_metabolic_rate.dart';
import 'calorie_target_for.dart';
import 'daily_energy_expenditure.dart';

class CalorieTargetResult {
  const CalorieTargetResult({
    required this.basalMetabolicRate,
    required this.totalDailyEnergyExpenditure,
    required this.calorieTarget,
  });

  final double basalMetabolicRate;
  final int totalDailyEnergyExpenditure;
  final int calorieTarget;
}

class CalorieTargetCalculator {
  CalorieTargetResult calculate(BodyProfile profile) {
    return CalorieTargetResult(
      basalMetabolicRate: basalMetabolicRate(profile),
      totalDailyEnergyExpenditure: totalDailyEnergyExpenditure(profile),
      calorieTarget: calorieTargetFor(profile),
    );
  }
}
