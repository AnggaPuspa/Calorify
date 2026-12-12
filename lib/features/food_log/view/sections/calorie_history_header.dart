import 'package:calorify/features/food_log/view_model/calorie_history_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class CalorieHistoryHeader extends StatelessWidget {
  const CalorieHistoryHeader({super.key, required this.model});

  final CalorieHistoryViewModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppH1('Riwayat Kalori'),
        if (model.showsDayList) ...[
          const SizedBox(height: AppSpacing.s4),
          Text(model.dateLabel, style: AppTextStyles.subhead()),
        ],
      ],
    );
  }
}
