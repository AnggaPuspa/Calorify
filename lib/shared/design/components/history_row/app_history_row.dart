import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppHistoryRow extends StatelessWidget {
  const AppHistoryRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    this.showDivider = true,
  });

  final String title;
  final String subtitle;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.historyRow,
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.hairline))
            : null,
      ),
      child: Row(
        children: [
          Expanded(child: _copy()),
          const SizedBox(width: AppSpacing.s12),
          Text(value, style: AppTextStyles.label()),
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
        Text(subtitle, style: AppTextStyles.subhead()),
      ],
    );
  }
}
