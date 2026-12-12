import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingBackBar extends StatelessWidget {
  const OnboardingBackBar({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s8,
        AppSpacing.s48,
        AppSpacing.s24,
        AppSpacing.s8,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AppNavIconAction(
          icon: AppIconName.chevronLeft,
          color: AppColors.textPrimary,
          onPressed: onBack,
        ),
      ),
    );
  }
}
