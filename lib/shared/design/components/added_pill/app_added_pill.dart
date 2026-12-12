import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppAddedPill extends StatelessWidget {
  const AppAddedPill({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s8,
        AppSpacing.s2,
        AppSpacing.s12,
        AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: AppColors.brandTint,
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            AppIconName.checkmark,
            color: AppColors.brand,
            size: AppSize.icon20,
          ),
          Text(
            'Ditambahkan',
            style: AppTextStyles.label(color: AppColors.brand),
          ),
        ],
      ),
    );
  }
}
