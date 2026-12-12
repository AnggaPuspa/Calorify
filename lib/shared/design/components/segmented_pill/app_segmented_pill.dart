import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppSegmentedPill extends StatelessWidget {
  const AppSegmentedPill({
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
    return Container(
      height: AppSize.segmentedPill,
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: AppColors.fillSubtle,
        borderRadius: BorderRadius.circular(AppRadius.r20),
      ),
      child: Row(
        children: [
          for (var index = 0; index < options.length; index++)
            Expanded(child: _pill(index)),
        ],
      ),
    );
  }

  Widget _pill(int index) {
    final selected = index == selectedIndex;
    return Material(
      color: selected ? AppColors.surface : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.r20),
      child: InkWell(
        onTap: () => onChanged(index),
        borderRadius: BorderRadius.circular(AppRadius.r20),
        child: Center(
          child: Text(
            options[index],
            style: AppTextStyles.label(
              color: selected ? AppColors.textPrimary : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
