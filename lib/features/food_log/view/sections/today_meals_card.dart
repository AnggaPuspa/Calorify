import 'package:calorify/features/food_log/view_model/today_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class TodayMealsCard extends StatelessWidget {
  const TodayMealsCard({
    super.key,
    required this.rows,
    required this.onSeeAll,
    required this.onAdd,
  });

  final List<TodayMealRowData> rows;
  final VoidCallback onSeeAll;
  final void Function(TodayMealRowData row) onAdd;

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
        Column(
          children: [
            for (var index = 0; index < rows.length; index++)
              AppMealRow(
                title: rows[index].title,
                subtitle: rows[index].subtitle,
                calories: rows[index].calorieLabel,
                onAdd: () => onAdd(rows[index]),
                showDivider: index < rows.length - 1,
              ),
          ],
        ),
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
}
