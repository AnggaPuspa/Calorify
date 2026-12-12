import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/onboarding/onboarding.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Builder(builder: _start));
  }
}

Widget _start(BuildContext context) {
  return StartPage(onStart: () => _openPhysicalData(context));
}

void _openPhysicalData(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (routeContext) {
        return PhysicalDataPage(
          onBack: () => Navigator.of(routeContext).pop(),
          onContinue: (draft) => _openTargetReady(routeContext, draft),
        );
      },
    ),
  );
}

void _openTargetReady(BuildContext context, PhysicalDataDraft draft) {
  // Aktivitas dan tujuan belum dirakit. Sementara memakai sedang + turun berat
  // supaya angka di layar Target Siap ikut data fisik yang baru diisi.
  final profile = BodyProfile(
    sex: draft.sex,
    ageYears: draft.ageYears,
    heightCm: draft.heightCm,
    weightKg: draft.weightKg,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
  final result = CalorieTargetCalculator().calculate(profile);
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (routeContext) {
        return TargetReadyPage(
          result: result,
          onBack: () => Navigator.of(routeContext).pop(),
          onStartUsing: () {},
        );
      },
    ),
  );
}
