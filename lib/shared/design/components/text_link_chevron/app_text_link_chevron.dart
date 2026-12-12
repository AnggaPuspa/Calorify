import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../typography/app_text_styles.dart';

class AppTextLinkChevron extends StatelessWidget {
  const AppTextLinkChevron({
    super.key,
    required this.label,
    required this.onPressed,
    this.branded = true,
    this.dense = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool branded;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final color = branded ? AppColors.brand : AppColors.textSecondary;
    final iconSize = branded ? AppSize.icon16 : AppSize.icon24;
    return InkWell(
      onTap: onPressed,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: dense ? 0 : AppSize.hit48,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: branded
                  ? AppTextStyles.label(color: color)
                  : AppTextStyles.subhead(color: color),
            ),
            AppIcon(AppIconName.chevronRight, color: color, size: iconSize),
          ],
        ),
      ),
    );
  }
}
