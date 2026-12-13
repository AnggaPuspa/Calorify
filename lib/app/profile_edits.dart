import 'package:calorify/features/food_log/food_log.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class ProfileEdits {
  const ProfileEdits({
    required this.today,
    required this.history,
    required this.profile,
  });

  final TodayViewModel today;
  final CalorieHistoryViewModel history;
  final ProfileViewModel profile;

  Future<void> editBody(BuildContext context) async {
    final current = profile.profile;
    if (current == null) return;
    await showEditPhysicalDataSheet(
      context,
      profile: current,
      onSave: (draft) {
        return _apply(
          context,
          profile.savePhysicalData(draft),
          'Data fisik disimpan.',
        );
      },
    );
  }

  Future<void> editActivity(BuildContext context) async {
    final current = profile.profile;
    if (current == null) return;
    await showEditActivitySheet(
      context,
      selected: current.activityLevel,
      onSave: (level) {
        return _apply(
          context,
          profile.saveActivity(level),
          'Aktivitas disimpan.',
        );
      },
    );
  }

  Future<void> editGoal(BuildContext context) async {
    final current = profile.profile;
    if (current == null) return;
    await showEditGoalSheet(
      context,
      selected: current.goal,
      onSave: (goal) {
        return _apply(context, profile.saveGoal(goal), 'Tujuan disimpan.');
      },
    );
  }

  Future<void> _apply(
    BuildContext context,
    Future<int?> saving,
    String message,
  ) async {
    final target = await saving;
    if (target == null || !context.mounted) return;
    await today.applyCalorieTarget(target);
    await history.applyCalorieTarget(target);
    if (!context.mounted) return;
    AppSnack.success(context, message);
  }
}
