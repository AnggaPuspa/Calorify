import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class TodayHeroCard extends StatelessWidget {
  const TodayHeroCard({
    super.key,
    required this.remainingText,
    required this.targetText,
    required this.eatenText,
    required this.onHistory,
  });

  final String remainingText;
  final String targetText;
  final String eatenText;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s24,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: AppSpacing.s4),
            AppHeroMetric(value: remainingText, unit: 'kkal'),
          ],
        ),
        AppStatPair(
          leading: AppStat(
            badge: const AppIconBadge(
              tone: AppBadgeTone.energy,
              icon: AppIconName.target,
            ),
            label: 'Target',
            value: targetText,
          ),
          trailing: AppStat(
            badge: const AppIconBadge(
              tone: AppBadgeTone.food,
              icon: AppIconName.forkKnife,
            ),
            label: 'Makan',
            value: eatenText,
          ),
        ),
      ],
    );
  }

  Widget _header() {
    return Row(
      children: [
        Text('Sisa kalori', style: AppTextStyles.subhead()),
        const Spacer(),
        AppTextLinkChevron(
          label: 'Riwayat',
          dense: true,
          onPressed: onHistory,
        ),
      ],
    );
  }
}
