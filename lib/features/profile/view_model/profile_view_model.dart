import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/profile/logic/activity_level.dart';
import 'package:calorify/features/profile/logic/body_profile.dart';
import 'package:calorify/features/profile/logic/calorie_goal.dart';
import 'package:calorify/features/profile/logic/physical_data_draft.dart';
import 'package:calorify/features/profile/logic/profile_summary.dart';
import 'package:calorify/features/profile/storage/profile_repository.dart';
import 'package:material_ui/material_ui.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({required ProfileRepository profiles})
    : _profiles = profiles;

  final ProfileRepository _profiles;

  ProfileSummary? summary;
  BodyProfile? profile;

  Future<void> reload() async {
    profile = await _profiles.read();
    final current = profile;
    summary = current == null ? null : summarizeProfile(current);
    notifyListeners();
  }

  Future<int?> savePhysicalData(PhysicalDataDraft draft) {
    return _replace(
      (current) => current.copyWith(
        sex: draft.sex,
        ageYears: draft.ageYears,
        heightCm: draft.heightCm,
        weightKg: draft.weightKg,
      ),
    );
  }

  Future<int?> saveActivity(ActivityLevel level) {
    return _replace((current) => current.copyWith(activityLevel: level));
  }

  Future<int?> saveGoal(CalorieGoal goal) {
    return _replace((current) => current.copyWith(goal: goal));
  }

  Future<int?> _replace(
    BodyProfile Function(BodyProfile current) change,
  ) async {
    final current = profile;
    if (current == null) return null;
    final next = change(current);
    await _profiles.save(next);
    await reload();
    return CalorieTargetCalculator().calculate(next).calorieTarget;
  }
}
