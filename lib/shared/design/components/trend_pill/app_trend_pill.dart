import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppTrendPill extends StatelessWidget {
  const AppTrendPill({super.key, required this.label, this.downward = true});

  final String label;
  final bool downward;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s10,
        AppSpacing.s6,
        AppSpacing.s12,
        AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: AppColors.fillSubtle,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (downward) ...[
            const AppIcon(
              AppIconName.arrowDownRight,
              color: AppColors.weight,
              size: AppSize.icon20,
            ),
            const SizedBox(width: AppSpacing.s4),
          ],
          Text(label, style: AppTextStyles.label()),
        ],
      ),
    );
  }
}
