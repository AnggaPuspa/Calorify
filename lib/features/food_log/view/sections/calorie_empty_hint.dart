import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class CalorieEmptyHint extends StatelessWidget {
  const CalorieEmptyHint({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIconBadge(
            tone: AppBadgeTone.food,
            icon: AppIconName.forkKnife,
          ),
          const SizedBox(height: AppSpacing.s12),
          AppH2(title),
          const SizedBox(height: AppSpacing.s4),
          Text(message, style: AppTextStyles.subhead()),
        ],
      ),
    );
  }
}
