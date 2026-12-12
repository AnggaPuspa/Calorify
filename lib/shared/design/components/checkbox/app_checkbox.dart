import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    required this.label,
    required this.onChanged,
  });

  final bool value;
  final String label;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0),
      child: InkWell(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSize.hit48),
          child: Row(
            children: [
              _box(),
              const SizedBox(width: AppSpacing.s16),
              Expanded(child: Text(label, style: AppTextStyles.body())),
            ],
          ),
        ),
      ),
    );
  }

  Widget _box() {
    return Container(
      width: AppSize.icon24,
      height: AppSize.icon24,
      decoration: BoxDecoration(
        color: value ? AppColors.brand : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.r4),
        border: value
            ? null
            : Border.all(
                color: AppColors.textSecondary,
                width: AppSize.checkboxBorder,
              ),
      ),
      child: value
          ? const AppIcon(
              AppIconName.checkmark,
              color: AppColors.onBrand,
              size: AppSize.icon16,
            )
          : null,
    );
  }
}
