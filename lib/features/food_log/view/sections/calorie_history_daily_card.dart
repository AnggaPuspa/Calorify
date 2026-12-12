import 'package:calorify/features/food_log/view_model/calorie_history_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import 'calorie_empty_hint.dart';

class CalorieHistoryDailyCard extends StatelessWidget {
  const CalorieHistoryDailyCard({
    super.key,
    required this.model,
    required this.onOpenDay,
  });

  final CalorieHistoryViewModel model;
  final ValueChanged<DateTime> onOpenDay;

  @override
  Widget build(BuildContext context) {
    final rows = model.dailyRows;
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s16,
        AppSpacing.s16,
        AppSpacing.s8,
      ),
      children: [
        const AppH2('Catatan per hari'),
        const SizedBox(height: AppSpacing.s4),
        if (rows.isEmpty)
          const CalorieEmptyHint(
            title: 'Belum ada catatan',
            message: 'Hari yang sudah dicatat akan tampil di daftar ini.',
          )
        else
          for (var index = 0; index < rows.length; index++)
            AppHistoryRow(
              value: rows[index].value,
              meta: rows[index].meta,
              onPressed: () => onOpenDay(rows[index].day),
              showDivider: index < rows.length - 1,
            ),
      ],
    );
  }
}
