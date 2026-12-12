import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class CalorieHistoryMonthSwitcher extends StatelessWidget {
  const CalorieHistoryMonthSwitcher({
    super.key,
    required this.title,
    required this.onPrevious,
    required this.onNext,
    required this.canGoNext,
  });

  final String title;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final bool canGoNext;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.hit48,
      child: Row(
        children: [
          AppNavIconAction(
            icon: AppIconName.chevronLeft,
            color: AppColors.textPrimary,
            onPressed: onPrevious,
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.body(color: AppColors.textPrimary),
            ),
          ),
          AppNavIconAction(
            icon: AppIconName.chevronRight,
            color: AppColors.textPrimary,
            onPressed: canGoNext ? onNext : null,
          ),
        ],
      ),
    );
  }
}
