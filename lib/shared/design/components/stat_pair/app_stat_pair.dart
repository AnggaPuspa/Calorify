import 'package:material_ui/material_ui.dart';

import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppStatPair extends StatelessWidget {
  const AppStatPair({
    super.key,
    required this.leading,
    required this.trailing,
  });

  final AppStat leading;
  final AppStat trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: leading),
        const SizedBox(width: AppSpacing.s16),
        Expanded(child: trailing),
      ],
    );
  }
}

class AppStat extends StatelessWidget {
  const AppStat({
    super.key,
    required this.badge,
    required this.label,
    required this.value,
    this.stacked = false,
  });

  final Widget badge;
  final String label;
  final String value;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    if (stacked) return _stack();
    return Row(
      children: [
        badge,
        const SizedBox(width: AppSpacing.s12),
        Expanded(child: _copy()),
      ],
    );
  }

  Widget _stack() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        badge,
        const SizedBox(height: AppSpacing.s12),
        Text(label, style: AppTextStyles.subhead()),
        const SizedBox(height: AppSpacing.s4),
        Text(value, style: AppTextStyles.headline()),
      ],
    );
  }

  Widget _copy() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.subhead()),
        Text(value, style: AppTextStyles.headline()),
      ],
    );
  }
}
