import 'package:calorify/features/food_log/view_model/calorie_history_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import 'calorie_empty_hint.dart';

class CalorieHistoryDayCard extends StatelessWidget {
  const CalorieHistoryDayCard({super.key, required this.model});

  final CalorieHistoryViewModel model;

  @override
  Widget build(BuildContext context) {
    final rows = model.mealRows;
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s4,
      ),
      children: [
        _total(),
        if (rows.isEmpty)
          const CalorieEmptyHint(
            title: 'Belum ada catatan',
            message: 'Makanan yang dicatat hari ini akan muncul di sini.',
          )
        else
          for (var index = 0; index < rows.length; index++)
            _mealRow(context, rows[index], index < rows.length - 1),
      ],
    );
  }

  Widget _mealRow(
    BuildContext context,
    HistoryMealRow row,
    bool showDivider,
  ) {
    return AppSwipeToDelete(
      itemKey: row.id,
      confirm: () => _confirmDelete(context, row),
      child: AppMealRow(
        title: row.title,
        calories: row.calorieLabel,
        meta: row.meta,
        onOpen: () {},
        showDivider: showDivider,
      ),
    );
  }

  Future<bool> _confirmDelete(
    BuildContext context,
    HistoryMealRow row,
  ) async {
    final confirmed = await AppConfirmDialog.show(
      context,
      title: 'Hapus ${row.title}?',
      message: 'Catatan ini akan dihapus dari hari yang dipilih.',
    );
    if (!confirmed) return false;
    await model.removeMeal(row.id);
    return false;
  }

  Widget _total() {
    return Container(
      height: AppSize.control56,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        children: [
          Expanded(child: Text('Total', style: AppTextStyles.subhead())),
          Text(model.dayTotalText, style: AppTextStyles.headline()),
        ],
      ),
    );
  }
}
