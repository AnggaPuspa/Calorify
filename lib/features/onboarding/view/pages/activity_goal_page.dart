import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/activity_goal_choices.dart';
import '../sections/onboarding_back_bar.dart';
import '../sections/start_bottom_action.dart';

class ActivityGoalPage extends StatefulWidget {
  const ActivityGoalPage({
    super.key,
    required this.onBack,
    required this.onCalculate,
  });

  final VoidCallback onBack;
  final void Function(ActivityLevel activity, CalorieGoal goal) onCalculate;

  @override
  State<ActivityGoalPage> createState() => _ActivityGoalPageState();
}

class _ActivityGoalPageState extends State<ActivityGoalPage> {
  ActivityLevel _activity = ActivityLevel.moderate;
  CalorieGoal _goal = CalorieGoal.loseWeight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        children: [
          OnboardingBackBar(onBack: widget.onBack),
          Expanded(child: _body()),
          StartBottomAction(
            label: 'Hitung target',
            onStart: () => widget.onCalculate(_activity, _goal),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppH1('Aktivitas & tujuan'),
          const SizedBox(height: AppSpacing.s16),
          ActivityGoalChoices(
            activity: _activity,
            goal: _goal,
            onActivity: (level) => setState(() => _activity = level),
            onGoal: (goal) => setState(() => _goal = goal),
          ),
        ],
      ),
    );
  }
}
