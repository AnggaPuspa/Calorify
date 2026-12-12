import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/features/weight_history/weight_history.dart';

import 'physical_data_input.dart';

BodyProfile bodyProfileFromPhysicalDraft(PhysicalDataDraft draft) {
  // Layar aktivitas dan tujuan belum dirakit. Target memakai sedang + turun berat.
  return BodyProfile(
    sex: draft.sex,
    ageYears: draft.ageYears,
    heightCm: draft.heightCm,
    weightKg: draft.weightKg,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}

Future<CalorieTargetResult> persistSetupProfile({
  required ProfileRepository profiles,
  required WeightRepository weights,
  required PhysicalDataDraft draft,
  DateTime? recordedOn,
}) async {
  final profile = bodyProfileFromPhysicalDraft(draft);
  await profiles.save(profile);
  if (await weights.latest() == null) {
    await weights.add(
      WeightEntry(day: recordedOn ?? DateTime.now(), kilograms: draft.weightKg),
    );
  }
  return CalorieTargetCalculator().calculate(profile);
}
