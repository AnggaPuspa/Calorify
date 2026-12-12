import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';
import '../add_session_button/app_add_session_button.dart';
import '../icon_badge/app_icon_badge.dart';

class AppMealRow extends StatelessWidget {
  const AppMealRow({
    super.key,
    required this.title,
    this.subtitle,
    required this.calories,
    required this.onAdd,
    this.showDivider = true,
  });

  final String title;
  final String? subtitle;
  final String calories;
  final VoidCallback? onAdd;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.listRow,
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.hairline))
            : null,
      ),
      child: Row(
        children: [
          const AppIconBadge(tone: AppBadgeTone.food, icon: AppIconName.forkKnife),
          const SizedBox(width: AppSpacing.s12),
          Expanded(child: _copy()),
          Text(calories, style: AppTextStyles.label()),
          const SizedBox(width: AppSpacing.s12),
          AppAddSessionButton(onPressed: onAdd),
        ],
      ),
    );
  }

  Widget _copy() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.bodySemibold()),
        if (subtitle != null) Text(subtitle!, style: AppTextStyles.subhead()),
      ],
    );
  }
}
