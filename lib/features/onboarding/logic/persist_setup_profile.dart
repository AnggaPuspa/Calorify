import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/features/weight_history/weight_history.dart';

BodyProfile bodyProfileFromPhysicalDraft(
  PhysicalDataDraft draft, {
  required ActivityLevel activityLevel,
  required CalorieGoal goal,
}) {
  return BodyProfile(
    sex: draft.sex,
    ageYears: draft.ageYears,
    heightCm: draft.heightCm,
    weightKg: draft.weightKg,
    activityLevel: activityLevel,
    goal: goal,
  );
}

Future<CalorieTargetResult> persistSetupProfile({
  required ProfileRepository profiles,
  required WeightRepository weights,
  required PhysicalDataDraft draft,
  required ActivityLevel activityLevel,
  required CalorieGoal goal,
  DateTime? recordedOn,
}) async {
  final profile = bodyProfileFromPhysicalDraft(
    draft,
    activityLevel: activityLevel,
    goal: goal,
  );
  await profiles.save(profile);
  if (await weights.latest() == null) {
    await weights.add(
      WeightEntry(day: recordedOn ?? DateTime.now(), kilograms: draft.weightKg),
    );
  }
  return CalorieTargetCalculator().calculate(profile);
}
