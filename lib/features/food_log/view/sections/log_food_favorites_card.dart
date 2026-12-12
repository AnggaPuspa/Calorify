import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/view_model/log_food_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import 'calorie_empty_hint.dart';

class LogFoodFavoritesCard extends StatelessWidget {
  const LogFoodFavoritesCard({
    super.key,
    required this.model,
    required this.onAdd,
    required this.onUndo,
  });

  final LogFoodViewModel model;
  final Future<void> Function(FavoriteMeal meal) onAdd;
  final Future<void> Function(FavoriteMeal meal) onUndo;

  @override
  Widget build(BuildContext context) {
    final rows = model.visibleFavorites;
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s20,
        AppSpacing.s20,
        AppSpacing.s4,
      ),
      children: [
        const AppH2('Favorit'),
        const SizedBox(height: AppSpacing.s4),
        if (rows.isEmpty)
          const CalorieEmptyHint(
            title: 'Tidak ada favorit',
            message: 'Coba kata lain, atau catat lewat input manual.',
          )
        else
          for (var index = 0; index < rows.length; index++)
            _row(rows[index], showDivider: index < rows.length - 1),
      ],
    );
  }

  Widget _row(FavoriteMeal meal, {required bool showDivider}) {
    final added = model.isFavoriteLogged(meal);
    return AppListRow(
      title: meal.name,
      subtitle: added ? null : model.calorieLabel(meal),
      detail: added ? const AppAddedPill() : null,
      leading: const AppIconBadge(
        tone: AppBadgeTone.food,
        icon: AppIconName.forkKnife,
      ),
      trailing: added
          ? AppButton(
              kind: AppButtonKind.text,
              label: 'Urungkan',
              onPressed: () => onUndo(meal),
            )
          : AppButton(
              kind: AppButtonKind.icon,
              icon: AppIconName.plus,
              onPressed: () => onAdd(meal),
            ),
      showDivider: showDivider,
    );
  }
}
