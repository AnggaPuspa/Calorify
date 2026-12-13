import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppOptionRow extends StatelessWidget {
  const AppOptionRow({
    super.key,
    required this.title,
    required this.onPressed,
    this.subtitle,
    this.selected = false,
    this.height = AppSize.control56,
    this.markColor = AppColors.textPrimary,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final double height;
  final Color markColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.brandTint : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            child: Row(
              children: [
                Expanded(child: _labels()),
                if (selected) ...[
                  const SizedBox(width: AppSpacing.s12),
                  AppIcon(
                    AppIconName.checkmark,
                    color: markColor,
                    size: AppSize.icon24,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _labels() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.body()),
        if (subtitle != null) Text(subtitle!, style: AppTextStyles.subhead()),
      ],
    );
  }
}
