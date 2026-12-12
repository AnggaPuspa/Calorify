import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppOptionRow extends StatelessWidget {
  const AppOptionRow({
    super.key,
    required this.title,
    required this.onPressed,
    this.value,
    this.selected = false,
  });

  final String title;
  final String? value;
  final bool selected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: AppSize.control56,
          child: Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.body())),
              if (value != null) ...[
                Text(value!, style: AppTextStyles.subhead()),
                const SizedBox(width: AppSpacing.s8),
              ],
              if (selected)
                const AppIcon(
                  AppIconName.checkmark,
                  color: AppColors.brand,
                  size: AppSize.icon20,
                )
              else
                const AppIcon(
                  AppIconName.chevronRight,
                  color: AppColors.textTertiary,
                  size: AppSize.icon16,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
