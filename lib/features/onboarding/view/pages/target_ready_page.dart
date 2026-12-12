import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';
import '../sections/onboarding_back_bar.dart';
import '../sections/start_bottom_action.dart';
import '../sections/target_ready_card.dart';
import '../sections/target_ready_intro.dart';

class TargetReadyPage extends StatelessWidget {
  const TargetReadyPage({
    super.key,
    required this.result,
    required this.onBack,
    required this.onStartUsing,
  });

  final CalorieTargetResult result;
  final VoidCallback onBack;
  final VoidCallback onStartUsing;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        children: [
          OnboardingBackBar(onBack: onBack),
          Expanded(child: _body()),
          StartBottomAction(label: 'Mulai pakai', onStart: onStartUsing),
        ],
      ),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s16,
        AppSpacing.s20,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TargetReadyIntro(),
          const SizedBox(height: AppSpacing.s32),
          TargetReadyCard(
            targetText: formatEnergyNumber(result.calorieTarget),
            bmrText: formatEnergyNumber(result.basalMetabolicRate),
            tdeeText: formatEnergyNumber(result.totalDailyEnergyExpenditure),
          ),
        ],
      ),
    );
  }
}
