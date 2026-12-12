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
    this.onAdd,
    this.meta,
    this.onOpen,
    this.showDivider = true,
  });

  final String title;
  final String? subtitle;
  final String calories;
  final VoidCallback? onAdd;
  final String? meta;
  final VoidCallback? onOpen;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onOpen,
        child: Container(
          height: AppSize.listRow,
          decoration: BoxDecoration(
            border: showDivider
                ? const Border(bottom: BorderSide(color: AppColors.hairline))
                : null,
          ),
          child: Row(
            children: [
              const AppIconBadge(
                tone: AppBadgeTone.food,
                icon: AppIconName.forkKnife,
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(child: _copy()),
              ..._trailing(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _trailing() {
    if (onOpen != null) {
      return [
        if (meta != null) Text(meta!, style: AppTextStyles.subhead()),
        const AppIcon(
          AppIconName.chevronRight,
          color: AppColors.textSecondary,
        ),
      ];
    }
    return [
      Text(
        calories,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.label(),
      ),
      const SizedBox(width: AppSpacing.s12),
      AppAddSessionButton(onPressed: onAdd),
    ];
  }

  Widget _copy() {
    final detail = onOpen != null ? calories : subtitle;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bodySemibold(),
        ),
        if (detail != null)
          Text(
            detail,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.subhead(),
          ),
      ],
    );
  }
}
