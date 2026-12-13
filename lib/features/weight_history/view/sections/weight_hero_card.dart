import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class WeightHeroCard extends StatelessWidget {
  const WeightHeroCard({super.key, required this.model});

  final WeightViewModel model;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s16,
      padding: const EdgeInsets.all(AppSpacing.s24),
      children: [
        Row(
          children: [
            Expanded(
              child: AppHeroMetric(value: model.latestText, unit: 'kg'),
            ),
            if (model.trendLabel != null)
              AppTrendPill(
                label: model.trendLabel!,
                downward: model.trend?.downward ?? true,
              ),
          ],
        ),
        AppWeightLineChart(
          values: model.chartValues,
          riseLabels: model.chartRiseLabels,
          startLabel: model.chartStartLabel,
          endLabel: model.chartEndLabel,
        ),
      ],
    );
  }
}
