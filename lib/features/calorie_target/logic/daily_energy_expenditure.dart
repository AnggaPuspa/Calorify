import 'package:calorify/features/profile/profile.dart';

import 'activity_factor.dart';
import 'basal_metabolic_rate.dart';

int totalDailyEnergyExpenditure(BodyProfile profile) {
  final resting = basalMetabolicRate(profile);
  final expenditure = resting * activityFactor(profile.activityLevel);
  return expenditure.round();
}
