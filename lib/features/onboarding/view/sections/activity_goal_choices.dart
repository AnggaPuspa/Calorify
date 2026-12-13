import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

const _maintainTitle = 'Pertahankan';
const _loseTitle = 'Turunkan berat';

class ActivityGoalChoices extends StatelessWidget {
  const ActivityGoalChoices({
    super.key,
    required this.activity,
    required this.goal,
    required this.onActivity,
    required this.onGoal,
  });

  final ActivityLevel activity;
  final CalorieGoal goal;
  final ValueChanged<ActivityLevel> onActivity;
  final ValueChanged<CalorieGoal> onGoal;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ChoiceCard(
          label: 'Aktivitas',
          children: [
            for (final level in ActivityLevel.values)
              _option(
                title: activityLevelLabel(level),
                selected: level == activity,
                onPressed: () => onActivity(level),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        _ChoiceCard(
          label: 'Tujuan',
          children: [
            _option(
              title: _maintainTitle,
              selected: goal == CalorieGoal.maintainWeight,
              onPressed: () => onGoal(CalorieGoal.maintainWeight),
            ),
            _option(
              title: _loseTitle,
              selected: goal == CalorieGoal.loseWeight,
              onPressed: () => onGoal(CalorieGoal.loseWeight),
            ),
          ],
        ),
      ],
    );
  }

  Widget _option({
    required String title,
    required bool selected,
    required VoidCallback onPressed,
  }) {
    return AppOptionRow(
      title: title,
      selected: selected,
      markColor: AppColors.brand,
      onPressed: onPressed,
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s4,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s12,
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s12,
      ),
      children: [
        Text(label, style: AppTextStyles.subhead()),
        Column(children: children),
      ],
    );
  }
}
