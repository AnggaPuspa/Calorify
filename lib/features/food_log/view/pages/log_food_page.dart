import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/logic/added_meal_message.dart';
import 'package:calorify/features/food_log/logic/meal_entry.dart';
import 'package:calorify/features/food_log/view_model/log_food_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/log_food_favorites_card.dart';
import '../sections/log_food_more_card.dart';
import '../sections/manual_meal_sheet.dart';
import '../sections/recent_meals_sheet.dart';

class LogFoodPage extends StatefulWidget {
  const LogFoodPage({
    super.key,
    required this.model,
    required this.onBack,
  });

  final LogFoodViewModel model;
  final VoidCallback onBack;

  @override
  State<LogFoodPage> createState() => _LogFoodPageState();
}

class _LogFoodPageState extends State<LogFoodPage> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.model,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.canvas,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _appBar(),
              Expanded(child: _body()),
            ],
          ),
        );
      },
    );
  }

  Widget _appBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s8,
        AppSpacing.s48,
        AppSpacing.s20,
        AppSpacing.s8,
      ),
      child: Row(
        children: [
          AppNavIconAction(
            icon: AppIconName.chevronLeft,
            color: AppColors.textPrimary,
            onPressed: widget.onBack,
          ),
          AppH1(widget.model.title),
        ],
      ),
    );
  }

  Future<void> _addFavorite(FavoriteMeal meal) {
    return _run(
      action: () => widget.model.addFavorite(meal),
      success: addedMealMessage(meal.name, widget.model.session),
    );
  }

  Future<void> _undoFavorite(FavoriteMeal meal) {
    return _run(action: () => widget.model.undoFavorite(meal));
  }

  Future<void> _addRecent(MealEntry meal) {
    return _run(
      action: () => widget.model.addRecent(meal),
      success: addedMealMessage(meal.name, widget.model.session),
    );
  }

  Future<void> _openManual() {
    return _showSheet(
      ManualMealSheet(
        onSave: (draft) async {
          await widget.model.saveManual(draft);
          if (!mounted) return;
          AppSnack.success(
            context,
            addedMealMessage(draft.name, widget.model.session),
          );
        },
      ),
    );
  }

  Future<void> _openRecent() {
    return _showSheet(
      ListenableBuilder(
        listenable: widget.model,
        builder: (context, _) {
          return RecentMealsSheet(model: widget.model, onAdd: _addRecent);
        },
      ),
    );
  }

  Future<void> _run({
    required Future<void> Function() action,
    String? success,
  }) async {
    try {
      await action();
      if (!mounted || success == null) return;
      AppSnack.success(context, success);
    } on FormatException catch (error) {
      if (!mounted) return;
      AppSnack.error(context, error.message);
    }
  }

  Future<void> _showSheet(Widget sheet) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.textPrimary.withValues(alpha: 0.3),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: sheet,
        );
      },
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      child: Column(
        children: [
          AppInputField(
            controller: _search,
            placeholder: 'Cari makanan...',
            leading: AppIconName.search,
            onChanged: widget.model.setQuery,
          ),
          const SizedBox(height: AppSpacing.s16),
          LogFoodFavoritesCard(
            model: widget.model,
            onAdd: _addFavorite,
            onUndo: _undoFavorite,
          ),
          const SizedBox(height: AppSpacing.s16),
          LogFoodMoreCard(
            recentSubtitle: widget.model.recentSubtitle,
            onRecent: _openRecent,
            onManual: _openManual,
          ),
        ],
      ),
    );
  }
}
