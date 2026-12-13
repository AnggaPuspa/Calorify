import 'package:calorify/features/weight_history/logic/body_mass_index.dart';
import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class WeightHeroCard extends StatelessWidget {
  const WeightHeroCard({super.key, required this.model, this.heightCm});

  final WeightViewModel model;
  final double? heightCm;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s16,
      padding: const EdgeInsets.all(AppSpacing.s24),
      children: [
        Row(
          children: [
            Expanded(child: _reading()),
            if (model.trendLabel != null)
              AppTrendPill(
                label: model.trendLabel!,
                downward: model.trend?.downward ?? true,
              ),
          ],
        ),
        _chart(),
      ],
    );
  }

  Widget _reading() {
    final bmi = bmiCaption(
      kilograms: model.latest?.kilograms,
      heightCm: heightCm,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppHeroMetric(value: model.latestText, unit: 'kg'),
        if (bmi != null) ...[
          const SizedBox(height: AppSpacing.s4),
          Text(bmi, style: AppTextStyles.subhead()),
        ],
      ],
    );
  }

  Widget _chart() {
    return AppWeightLineChart(
      values: model.chartValues,
      riseLabels: model.chartRiseLabels,
      startLabel: model.chartStartLabel,
      endLabel: model.chartEndLabel,
    );
  }
}
