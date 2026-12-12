import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppHeroMetric extends StatelessWidget {
  const AppHeroMetric({
    super.key,
    this.label,
    required this.value,
    required this.unit,
  });

  final String? label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: AppTextStyles.subhead()),
          const SizedBox(height: AppSpacing.s4),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(value, style: AppTextStyles.display()),
            const SizedBox(width: AppSpacing.s8),
            Text(unit, style: AppTextStyles.body(color: AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }
}
