import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppTextLinkChevron extends StatelessWidget {
  const AppTextLinkChevron({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSize.hit48),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: AppTextStyles.label(color: AppColors.brand)),
            const SizedBox(width: AppSpacing.s4),
            const AppIcon(
              AppIconName.chevronRight,
              color: AppColors.brand,
              size: AppSize.icon16,
            ),
          ],
        ),
      ),
    );
  }
}
