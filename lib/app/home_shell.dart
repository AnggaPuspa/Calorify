import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.store,
    required this.calorieTarget,
  });

  final CalorieDatabase store;
  final int calorieTarget;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late final TodayViewModel _today = TodayViewModel(
    meals: widget.store.meals,
    calorieTarget: widget.calorieTarget,
  );
  late final CalorieHistoryViewModel _history = CalorieHistoryViewModel(
    meals: widget.store.meals,
    calorieTarget: widget.calorieTarget,
  );
  late final WeightViewModel _weight = WeightViewModel(
    weights: widget.store.weights,
  );
  late final ProfileViewModel _profile = ProfileViewModel(
    profiles: widget.store.profiles,
  );
  AppTab _tab = AppTab.today;
  var _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _today.reload();
    await _weight.reload();
    await _profile.reload();
    if (!mounted) return;
    setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        children: [
          Expanded(child: _page()),
          AppTabBar(selected: _tab, onChanged: _selectTab),
        ],
      ),
    );
  }

  Widget _page() {
    if (!_ready) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.brand),
      );
    }
    if (_tab == AppTab.profile) {
      return ListenableBuilder(
        listenable: _profile,
        builder: (context, _) {
          return ProfilePage(
            summary: _profile.summary,
            onEditBody: _editPhysicalData,
          );
        },
      );
    }
    if (_tab == AppTab.weight) {
      return ListenableBuilder(
        listenable: _weight,
        builder: (context, _) {
          return WeightPage(model: _weight, onSeeAll: _openAllWeights);
        },
      );
    }
    return ListenableBuilder(
      listenable: _today,
      builder: (context, _) {
        return TodayPage(
          model: _today,
          onHistory: _openHistory,
          onSeeAll: _openHistory,
          onAddMeal: _openQuickAdd,
        );
      },
    );
  }

  Future<void> _openQuickAdd(MealSession session) async {
    final model = LogFoodViewModel(
      meals: widget.store.meals,
      favorites: widget.store.favorites,
      session: session,
      day: _today.day,
    );
    await model.reload();
    if (!mounted) return;
    var openFullLog = false;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.textPrimary.withValues(alpha: 0.3),
      builder: (sheetContext) {
        return QuickAddSheet(
          model: model,
          onSeeMore: () {
            openFullLog = true;
            Navigator.of(sheetContext).pop();
          },
        );
      },
    );
    if (openFullLog && mounted) await _openLogFoodPage(model);
    await _today.reload();
  }

  Future<void> _openLogFoodPage(LogFoodViewModel model) async {
    await Navigator.of(context).push(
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

  Future<void> _openAllWeights() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) {
          return AllWeightHistoryPage(
            model: _weight,
            onBack: () => Navigator.of(routeContext).pop(),
          );
        },
      ),
    );
  }

  Future<void> _openHistory() async {
    await _history.showFocusedDay();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) {
          return CalorieHistoryPage(
            model: _history,
            onBack: () => Navigator.of(routeContext).pop(),
          );
        },
      ),
    );
  }

  Future<void> _editPhysicalData() async {
    final current = _profile.profile;
    if (current == null) return;
    await showEditPhysicalDataSheet(
      context,
      profile: current,
      onSave: _savePhysicalData,
    );
  }

  Future<void> _savePhysicalData(PhysicalDataDraft draft) async {
    final target = await _profile.savePhysicalData(draft);
    if (target == null || !mounted) return;
    await _today.applyCalorieTarget(target);
    await _history.applyCalorieTarget(target);
    if (!mounted) return;
    AppSnack.success(context, 'Data fisik disimpan.');
  }

  void _selectTab(AppTab tab) {
    setState(() => _tab = tab);
    if (tab == AppTab.weight) _weight.reload();
    if (tab == AppTab.profile) _profile.reload();
  }
}
