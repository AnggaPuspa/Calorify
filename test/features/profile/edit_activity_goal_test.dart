import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('aktivitas baru tetap memakai tujuan yang tersimpan', () async {
    final harness = await _openStore();
    final model = ProfileViewModel(profiles: harness.store.profiles);
    await model.reload();

    final target = await model.saveActivity(ActivityLevel.rare);

    expect(model.profile?.activityLevel, ActivityLevel.rare);
    expect(model.profile?.goal, CalorieGoal.loseWeight);
    expect(
      target,
      CalorieTargetCalculator().calculate(model.profile!).calorieTarget,
    );
    await harness.close();
  });

  test('tujuan baru tetap memakai aktivitas yang tersimpan', () async {
    final harness = await _openStore();
    final model = ProfileViewModel(profiles: harness.store.profiles);
    await model.reload();

    await model.saveGoal(CalorieGoal.maintainWeight);

    expect(model.profile?.goal, CalorieGoal.maintainWeight);
    expect(model.profile?.activityLevel, ActivityLevel.moderate);
    expect(model.summary?.goalLabel, 'Pertahankan berat');
    await harness.close();
  });

  testWidgets('sheet aktivitas mengirim tingkat yang dipilih', (tester) async {
    ActivityLevel? saved;
    await tester.pumpWidget(_activityApp((level) async => saved = level));
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('Sedang (1,55)'), findsOneWidget);
    await tester.tap(find.text('Jarang (1,2)'));
    await tester.pump();
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(saved, ActivityLevel.rare);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sheet tujuan mengirim pertahankan berat', (tester) async {
    CalorieGoal? saved;
    await tester.pumpWidget(_goalApp((goal) async => saved = goal));
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('Sesuai TDEE'), findsOneWidget);
    expect(find.text('TDEE − 500 kkal'), findsOneWidget);
    await tester.tap(find.text('Pertahankan berat'));
    await tester.pump();
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(saved, CalorieGoal.maintainWeight);
  });
}

Widget _activityApp(Future<void> Function(ActivityLevel level) onSave) {
  return _launcher((context) {
    showEditActivitySheet(
      context,
      selected: ActivityLevel.moderate,
      onSave: onSave,
    );
  });
}

Widget _goalApp(Future<void> Function(CalorieGoal goal) onSave) {
  return _launcher((context) {
    showEditGoalSheet(
      context,
      selected: CalorieGoal.loseWeight,
      onSave: onSave,
    );
  });
}

Widget _launcher(void Function(BuildContext context) open) {
  return MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (context) {
          return TextButton(
            onPressed: () => open(context),
            child: const Text('Buka'),
          );
        },
      ),
    ),
  );
}

BodyProfile _male() {
  return BodyProfile(
    sex: Sex.male,
    ageYears: 20,
    heightCm: 170,
    weightKg: 65,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}

class _Harness {
  _Harness(this.directory, this.store);

  final Directory directory;
  final CalorieDatabase store;

  Future<void> close() async {
    await store.close();
    await directory.delete(recursive: true);
  }
}

Future<_Harness> _openStore() async {
  final directory = await Directory.systemTemp.createTemp('calorify');
  final path = '${directory.path}${Platform.pathSeparator}calorify.db';
  final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
  await store.open();
  await store.profiles.save(_male());
  return _Harness(directory, store);
}
