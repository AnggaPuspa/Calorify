import 'package:calorify/features/onboarding/onboarding.dart';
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
          onContinue: _keepPhysicalData,
        );
      },
    ),
  );
}

// Layar aktivitas belum dirakit. Data yang lolos validasi ditahan di sini.
void _keepPhysicalData(PhysicalDataDraft draft) {}
