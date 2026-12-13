import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppListRow extends StatelessWidget {
  const AppListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.detail,
    this.leading,
    this.trailing,
    this.onPressed,
    this.minHeight = AppSize.listRow,
    this.showDivider = false,
    this.titleStyle,
    this.trailingGap = AppSpacing.s12,
    this.eyebrow,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? detail;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onPressed;
  final double minHeight;
  final bool showDivider;
  final TextStyle? titleStyle;
  final double trailingGap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(minHeight: minHeight),
          decoration: BoxDecoration(
            border: showDivider
                ? const Border(bottom: BorderSide(color: AppColors.hairline))
                : null,
          ),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: AppSpacing.s16),
              ],
              Expanded(child: _copy()),
              if (trailing != null) ...[
                SizedBox(width: trailingGap),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _copy() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) Text(eyebrow!, style: AppTextStyles.subhead()),
        Text(title, style: titleStyle ?? AppTextStyles.body()),
        if (detail != null) ...[
          const SizedBox(height: AppSpacing.s4),
          detail!,
        ] else if (subtitle != null)
          Text(subtitle!, style: AppTextStyles.subhead()),
      ],
    );
  }
}
