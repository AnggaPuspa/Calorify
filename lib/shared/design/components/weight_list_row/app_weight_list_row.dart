import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppWeightListRow extends StatelessWidget {
  const AppWeightListRow({
    super.key,
    required this.title,
    required this.value,
    this.showDivider = true,
    this.onPressed,
  });

  final String title;
  final String value;
  final bool showDivider;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: AppSize.control56,
          decoration: BoxDecoration(
            border: showDivider
                ? const Border(bottom: BorderSide(color: AppColors.hairline))
                : null,
          ),
          child: Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.body())),
              const SizedBox(width: AppSpacing.s16),
              Text(value, style: AppTextStyles.body()),
            ],
          ),
        ),
      ),
    );
  }
}
