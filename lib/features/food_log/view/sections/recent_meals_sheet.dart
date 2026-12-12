import 'package:calorify/features/food_log/logic/meal_entry.dart';
import 'package:calorify/features/food_log/view_model/log_food_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

import 'calorie_empty_hint.dart';

class RecentMealsSheet extends StatelessWidget {
  const RecentMealsSheet({
    super.key,
    required this.model,
    required this.onAdd,
  });

  final LogFoodViewModel model;
  final Future<void> Function(MealEntry meal) onAdd;

  @override
  Widget build(BuildContext context) {
    final rows = model.recentMeals;
    return AppBottomSheet(
      title: 'Terakhir dimakan',
      child: rows.isEmpty
          ? const CalorieEmptyHint(
              title: 'Belum ada catatan',
              message: 'Makanan yang baru dicatat akan muncul di sini.',
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var index = 0; index < rows.length; index++)
                  AppListRow(
                    title: rows[index].name,
                    subtitle:
                        '${formatEnergyNumber(rows[index].calories)} kkal',
                    minHeight: AppSize.sheetRow,
                    leading: const AppIconBadge(
                      tone: AppBadgeTone.food,
                      icon: AppIconName.forkKnife,
                    ),
                    trailing: AppButton(
                      kind: AppButtonKind.icon,
                      icon: AppIconName.plus,
                      onPressed: () => onAdd(rows[index]),
                    ),
                    showDivider: index < rows.length - 1,
                  ),
              ],
            ),
    );
  }
}
