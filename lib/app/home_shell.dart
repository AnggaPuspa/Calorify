import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/food_log/food_log.dart';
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
  AppTab _tab = AppTab.today;
  var _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _today.reload();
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
    return ListenableBuilder(
      listenable: _today,
      builder: (context, _) {
        return TodayPage(
          model: _today,
          onHistory: _ignore,
          onSeeAll: _ignore,
          onAddMeal: (_) => _ignore(),
        );
      },
    );
  }

  void _selectTab(AppTab tab) {
    if (tab != AppTab.today) return;
    setState(() => _tab = tab);
  }

  void _ignore() {}
}
