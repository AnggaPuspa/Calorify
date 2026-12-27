import 'package:calorify/features/food_log/food_log.dart';
import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:material_ui/material_ui.dart';

Future<void> openLogFoodPage(BuildContext context, LogFoodViewModel model) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (routeContext) {
        return LogFoodPage(
          model: model,
          onBack: () => Navigator.of(routeContext).pop(),
        );
      },
    ),
  );
}

Future<void> openAllWeights(BuildContext context, WeightViewModel weight) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (routeContext) {
        return AllWeightHistoryPage(
          model: weight,
          onBack: () => Navigator.of(routeContext).pop(),
        );
      },
    ),
  );
}

Future<void> openCalorieHistory(
  BuildContext context,
  CalorieHistoryViewModel history,
) async {
  await history.showFocusedDay();
  if (!context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (routeContext) {
        return CalorieHistoryPage(
          model: history,
          onBack: () => Navigator.of(routeContext).pop(),
        );
      },
    ),
  );
}
