import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/view_model/log_food_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class QuickAddSheet extends StatelessWidget {
  const QuickAddSheet({
    super.key,
    required this.model,
    required this.onSeeMore,
  });

  final LogFoodViewModel model;
  final VoidCallback onSeeMore;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: model,
      builder: (context, _) {
        final rows = model.favorites;
        return AppBottomSheet(
          title: model.quickAddTitle,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var index = 0; index < rows.length; index++)
                _row(
                  context,
                  rows[index],
                  showDivider: index < rows.length - 1,
                ),
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.s16),
                child: AppTextLinkChevron(
                  label: 'Lihat lainnya',
                  onPressed: onSeeMore,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _row(
    BuildContext context,
    FavoriteMeal meal, {
    required bool showDivider,
  }) {
    final added = model.isFavoriteLogged(meal);
    return AppListRow(
      title: meal.name,
      subtitle: added ? null : model.calorieLabel(meal),
      detail: added ? const AppAddedPill() : null,
      minHeight: AppSize.sheetRow,
      leading: const AppIconBadge(
        tone: AppBadgeTone.food,
        icon: AppIconName.forkKnife,
      ),
      trailing: added
          ? AppButton(
              kind: AppButtonKind.text,
              label: 'Urungkan',
              onPressed: () => _undo(context, meal),
            )
          : AppButton(
              kind: AppButtonKind.icon,
              icon: AppIconName.plus,
              onPressed: () => _add(context, meal),
            ),
      showDivider: showDivider,
    );
  }

  Future<void> _add(BuildContext context, FavoriteMeal meal) async {
    try {
      await model.addFavorite(meal);
    } on FormatException catch (error) {
      if (!context.mounted) return;
      AppSnack.error(context, error.message);
    }
  }

  Future<void> _undo(BuildContext context, FavoriteMeal meal) async {
    try {
      await model.undoFavorite(meal);
    } on FormatException catch (error) {
      if (!context.mounted) return;
      AppSnack.error(context, error.message);
    }
  }
}
