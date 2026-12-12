import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/app/launch_gate.dart';
import 'package:calorify/app/open_calorie_store.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CalorifyApp());
}

class CalorifyApp extends StatefulWidget {
  const CalorifyApp({super.key});

  @override
  State<CalorifyApp> createState() => _CalorifyAppState();
}

class _CalorifyAppState extends State<CalorifyApp> {
  late final Future<CalorieDatabase> _store = openCalorieStore();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FutureBuilder<CalorieDatabase>(
        future: _store,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Scaffold(
              backgroundColor: AppColors.canvas,
              body: Center(
                child: Text(
                  snapshot.error.toString(),
                  style: AppTextStyles.body(color: AppColors.summary),
                ),
              ),
            );
          }
          final store = snapshot.data;
          if (store == null) {
            return const Scaffold(
              backgroundColor: AppColors.canvas,
              body: Center(
                child: CircularProgressIndicator(color: AppColors.brand),
              ),
            );
          }
          return LaunchGate(store: store);
        },
      ),
    );
  }
}
