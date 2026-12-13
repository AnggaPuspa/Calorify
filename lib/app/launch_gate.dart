import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/app/home_shell.dart';
import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/onboarding/onboarding.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class LaunchGate extends StatefulWidget {
  const LaunchGate({super.key, required this.store});

  final CalorieDatabase store;

  @override
  State<LaunchGate> createState() => _LaunchGateState();
}

class _LaunchGateState extends State<LaunchGate> {
  BodyProfile? _profile;
  var _ready = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final profile = await widget.store.profiles.read();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _ready = true;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _ready = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return const Scaffold(
        backgroundColor: AppColors.canvas,
        body: Center(child: CircularProgressIndicator(color: AppColors.brand)),
      );
    }
    if (_error != null) {
      return Scaffold(
        backgroundColor: AppColors.canvas,
        body: Center(
          child: Text(_error!, style: AppTextStyles.body(color: AppColors.summary)),
        ),
      );
    }
    final profile = _profile;
    if (profile == null) {
      return StartPage(onStart: () => _openPhysicalData(context));
    }
    return HomeShell(
      store: widget.store,
      calorieTarget: CalorieTargetCalculator().calculate(profile).calorieTarget,
      onReset: _reset,
    );
  }

  Future<void> _reset() async {
    await widget.store.clear();
    if (!mounted) return;
    setState(() {
      _profile = null;
      _error = null;
    });
  }

  void _openPhysicalData(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) {
          return PhysicalDataPage(
            onBack: () => Navigator.of(routeContext).pop(),
            onContinue: (draft) => _openActivityGoal(routeContext, draft),
          );
        },
      ),
    );
  }

  void _openActivityGoal(BuildContext context, PhysicalDataDraft draft) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) {
          return ActivityGoalPage(
            onBack: () => Navigator.of(routeContext).pop(),
            onCalculate: (activity, goal) {
              _openTargetReady(routeContext, draft, activity, goal);
            },
          );
        },
      ),
    );
  }

  void _openTargetReady(
    BuildContext context,
    PhysicalDataDraft draft,
    ActivityLevel activity,
    CalorieGoal goal,
  ) {
    final result = CalorieTargetCalculator().calculate(
      bodyProfileFromPhysicalDraft(
        draft,
        activityLevel: activity,
        goal: goal,
      ),
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) {
          return TargetReadyPage(
            result: result,
            onBack: () => Navigator.of(routeContext).pop(),
            onStartUsing: () => _finishSetup(routeContext, draft, activity, goal),
          );
        },
      ),
    );
  }

  Future<void> _finishSetup(
    BuildContext context,
    PhysicalDataDraft draft,
    ActivityLevel activity,
    CalorieGoal goal,
  ) async {
    try {
      await persistSetupProfile(
        profiles: widget.store.profiles,
        weights: widget.store.weights,
        draft: draft,
        activityLevel: activity,
        goal: goal,
      );
    } on FormatException catch (error) {
      if (!context.mounted) return;
      AppSnack.error(context, error.message);
      return;
    }
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => LaunchGate(store: widget.store),
      ),
      (route) => false,
    );
  }
}
