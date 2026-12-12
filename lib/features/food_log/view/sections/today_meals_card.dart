import 'package:calorify/features/food_log/logic/meal_session.dart';
import 'package:calorify/features/food_log/view_model/today_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class TodayMealsCard extends StatelessWidget {
  const TodayMealsCard({
    super.key,
    required this.rows,
    required this.onSeeAll,
    required this.onAdd,
    required this.onDelete,
  });

  final List<TodayMealRowData> rows;
  final VoidCallback onSeeAll;
  final ValueChanged<MealSession> onAdd;
  final Future<void> Function(MealSession session) onDelete;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s4,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s24,
        AppSpacing.s24,
        AppSpacing.s24,
        AppSpacing.s4,
      ),
      children: [
        _header(),
        for (var index = 0; index < rows.length; index++)
          _sessionRow(context, rows[index], index < rows.length - 1),
      ],
    );
  }

  Widget _header() {
    return Row(
      children: [
        const Expanded(child: AppH2('Makanan hari ini')),
        AppTextLinkChevron(
          label: 'Lihat semua',
          branded: false,
          dense: true,
          onPressed: onSeeAll,
        ),
      ],
    );
  }

  Widget _sessionRow(
    BuildContext context,
    TodayMealRowData row,
    bool showDivider,
  ) {
    return AppSwipeToDelete(
      itemKey: row.session.storageKey,
      enabled: row.canDelete,
      confirm: () => _confirmDelete(context, row),
      child: AppMealRow(
        title: row.title,
        subtitle: row.subtitle,
        calories: row.calorieLabel,
        onAdd: () => onAdd(row.session),
        showDivider: showDivider,
      ),
    );
  }

  Future<bool> _confirmDelete(
    BuildContext context,
    TodayMealRowData row,
  ) async {
    final confirmed = await AppConfirmDialog.show(
      context,
      title: 'Hapus ${row.title}?',
      message:
          'Semua makanan di ${row.title.toLowerCase()} hari ini akan dihapus.',
    );
    if (!confirmed) return false;
    await onDelete(row.session);
    return false;
  }
}
