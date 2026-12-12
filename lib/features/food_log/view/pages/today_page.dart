import 'package:calorify/features/food_log/logic/meal_session.dart';
import 'package:calorify/features/food_log/view_model/today_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/today_hero_card.dart';
import '../sections/today_meals_card.dart';

class TodayPage extends StatelessWidget {
  const TodayPage({
    super.key,
    required this.model,
    required this.onHistory,
    required this.onSeeAll,
    required this.onAddMeal,
  });

  final TodayViewModel model;
  final VoidCallback onHistory;
  final VoidCallback onSeeAll;
  final ValueChanged<MealSession> onAddMeal;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s48,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      child: Column(
        children: [
          AppTopBar.root(title: 'Hari Ini', trailing: model.dateLabel),
          const SizedBox(height: AppSpacing.s16),
          TodayHeroCard(
            remainingText: model.remainingText,
            targetText: model.targetText,
            eatenText: model.eatenText,
            onHistory: onHistory,
          ),
          const SizedBox(height: AppSpacing.s16),
          TodayMealsCard(
            rows: model.mealRows,
            onSeeAll: onSeeAll,
            onAdd: onAddMeal,
            onDelete: model.removeSession,
          ),
        ],
      ),
    );
  }
}
