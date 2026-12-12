import 'package:calorify/features/profile/profile.dart';

import 'calorie_factors.dart';

double activityFactor(ActivityLevel level) {
  if (level == ActivityLevel.rare) return rareActivityFactor;
  if (level == ActivityLevel.light) return lightActivityFactor;
  if (level == ActivityLevel.moderate) return moderateActivityFactor;
  return heavyActivityFactor;
}
