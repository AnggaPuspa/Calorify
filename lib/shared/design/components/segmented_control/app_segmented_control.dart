import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppSegmentedControl extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < options.length; index++) ...[
          if (index > 0) const SizedBox(width: AppSpacing.s8),
          Expanded(child: _segment(index)),
        ],
      ],
    );
  }

  Widget _segment(int index) {
    final selected = index == selectedIndex;
    return Material(
      color: selected ? AppColors.brand : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r24),
        side: selected
            ? BorderSide.none
            : const BorderSide(color: AppColors.textSecondary),
      ),
      child: InkWell(
        onTap: () => onChanged(index),
        borderRadius: BorderRadius.circular(AppRadius.r24),
        child: SizedBox(
          height: AppSize.hit48,
          child: _content(options[index], selected),
        ),
      ),
    );
  }

  Widget _content(String label, bool selected) {
    final color = selected ? AppColors.onBrand : AppColors.textPrimary;
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (selected) ...[
            AppIcon(AppIconName.checkmark, color: color, size: AppSize.icon20),
            const SizedBox(width: AppSpacing.s8),
          ],
          Text(label, style: AppTextStyles.label(color: color)),
        ],
      ),
    );
  }
}
