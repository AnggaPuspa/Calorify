import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class TargetReadyCard extends StatelessWidget {
  const TargetReadyCard({
    super.key,
    required this.targetText,
    required this.bmrText,
    required this.tdeeText,
  });

  final String targetText;
  final String bmrText;
  final String tdeeText;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s24,
      children: [
        AppHeroMetric(
          label: 'Target kalori harian',
          value: targetText,
          unit: 'kkal',
        ),
        AppStatPair(
          leading: AppStat(
            stacked: true,
            badge: const AppIconBadge(
              tone: AppBadgeTone.energy,
              icon: AppIconName.flame,
            ),
            label: 'BMR',
            value: bmrText,
          ),
          trailing: AppStat(
            stacked: true,
            badge: const AppIconBadge(
              tone: AppBadgeTone.energy,
              icon: AppIconName.bolt,
            ),
            label: 'TDEE',
            value: tdeeText,
          ),
        ),
      ],
    );
  }
}
