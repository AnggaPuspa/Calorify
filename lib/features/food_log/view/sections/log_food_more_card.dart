import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class LogFoodMoreCard extends StatelessWidget {
  const LogFoodMoreCard({
    super.key,
    required this.recentSubtitle,
    this.onRecent,
    this.onManual,
  });

  final String recentSubtitle;
  final VoidCallback? onRecent;
  final VoidCallback? onManual;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s20,
        vertical: AppSpacing.s4,
      ),
      children: [
        AppListRow(
          title: 'Terakhir dimakan',
          subtitle: recentSubtitle,
          leading: const AppIconBadge(
            tone: AppBadgeTone.neutral,
            icon: AppIconName.clock,
          ),
          trailing: const AppIcon(
            AppIconName.chevronRight,
            color: AppColors.textSecondary,
          ),
          onPressed: onRecent,
          showDivider: true,
        ),
        AppListRow(
          title: 'Input manual',
          subtitle: 'Tulis nama & kalori',
          leading: const AppIconBadge(
            tone: AppBadgeTone.food,
            icon: AppIconName.forkKnife,
          ),
          trailing: const AppIcon(
            AppIconName.chevronRight,
            color: AppColors.textSecondary,
          ),
          onPressed: onManual,
        ),
      ],
    );
  }
}
