import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppHistoryRow extends StatelessWidget {
  const AppHistoryRow({
    super.key,
    required this.value,
    required this.meta,
    this.onPressed,
    this.showDivider = true,
  });

  final String value;
  final String meta;
  final VoidCallback? onPressed;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: AppSize.historyRow,
          decoration: BoxDecoration(
            border: showDivider
                ? const Border(bottom: BorderSide(color: AppColors.hairline))
                : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(value, style: AppTextStyles.titleM()),
              ),
              const SizedBox(width: AppSpacing.s12),
              Text(meta, style: AppTextStyles.subhead()),
              const AppIcon(
                AppIconName.chevronRight,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
