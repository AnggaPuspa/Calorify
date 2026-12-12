import 'package:calorify/features/food_log/view_model/calorie_history_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class CalorieHistoryChartCard extends StatelessWidget {
  const CalorieHistoryChartCard({super.key, required this.model});

  final CalorieHistoryViewModel model;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s12,
      padding: const EdgeInsets.all(AppSpacing.s16),
      children: [
        const Row(
          children: [
            AppIconBadge(tone: AppBadgeTone.energy, icon: AppIconName.flame),
            SizedBox(width: AppSpacing.s12),
            AppH2('Rata-rata harian'),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeroMetric(value: model.averageText, unit: 'kkal'),
            const SizedBox(height: AppSpacing.s4),
            Text(model.periodCaption, style: AppTextStyles.caption()),
          ],
        ),
        AppMonthlyBarChart(
          bars: [
            for (final bar in model.chartBars)
              AppChartBar(label: bar.label, value: bar.calories),
          ],
          target: model.calorieTarget.toDouble(),
        ),
      ],
    );
  }
}
