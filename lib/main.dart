import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/app/launch_gate.dart';
import 'package:calorify/app/open_calorie_store.dart';
import 'package:calorify/features/launch/launch.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  LicenseRegistry.addLicense(_plusJakartaSansLicense);
  SystemChrome.setSystemUIOverlayStyle(_navigationBar);
  runApp(const CalorifyApp());
}

Stream<LicenseEntry> _plusJakartaSansLicense() async* {
  final license = await rootBundle.loadString('assets/fonts/OFL.txt');
  yield LicenseEntryWithLineBreaks(const ['Plus Jakarta Sans'], license);
}

const _navigationBar = SystemUiOverlayStyle(
  systemNavigationBarColor: AppColors.surface,
  systemNavigationBarDividerColor: AppColors.surface,
  systemNavigationBarIconBrightness: Brightness.dark,
  systemNavigationBarContrastEnforced: false,
);

class CalorifyApp extends StatefulWidget {
  const CalorifyApp({super.key});

  @override
  State<CalorifyApp> createState() => _CalorifyAppState();
}

class _CalorifyAppState extends State<CalorifyApp> {
  late final Future<CalorieDatabase> _store = openCalorieStore();
  var _introDone = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FutureBuilder<CalorieDatabase>(
        future: _store,
        builder: (context, snapshot) => _home(snapshot),
      ),
    );
  }

  Widget _home(AsyncSnapshot<CalorieDatabase> snapshot) {
    final store = snapshot.data;
    if (!_introDone || (store == null && !snapshot.hasError)) {
      return LaunchIntro(onFinished: _finishIntro);
    }
    if (snapshot.hasError || store == null) return _failure(snapshot.error);
    return LaunchGate(store: store);
  }

  Widget _failure(Object? error) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Center(
        child: Text(
          '$error',
          style: AppTextStyles.body(color: AppColors.summary),
        ),
      ),
    );
  }

  void _finishIntro() {
    if (!mounted || _introDone) return;
    setState(() => _introDone = true);
  }
}
