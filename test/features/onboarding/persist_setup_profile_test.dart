import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/onboarding/onboarding.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('profil dan berat tersimpan lalu target tetap 2007', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();

    final result = await persistSetupProfile(
      profiles: store.profiles,
      weights: store.weights,
      draft: const PhysicalDataDraft(
        sex: Sex.male,
        ageYears: 20,
        heightCm: 170,
        weightKg: 65,
      ),
      activityLevel: ActivityLevel.moderate,
      goal: CalorieGoal.loseWeight,
      recordedOn: DateTime(2026, 12, 12),
    );

    expect(result.calorieTarget, 2007);
    expect((await store.profiles.read())?.weightKg, 65);
    expect((await store.profiles.read())?.activityLevel, ActivityLevel.moderate);
    expect((await store.profiles.read())?.goal, CalorieGoal.loseWeight);
    expect((await store.weights.latest())?.kilograms, 65);

    await persistSetupProfile(
      profiles: store.profiles,
      weights: store.weights,
      draft: const PhysicalDataDraft(
        sex: Sex.male,
        ageYears: 20,
        heightCm: 170,
        weightKg: 65,
      ),
      activityLevel: ActivityLevel.rare,
      goal: CalorieGoal.maintainWeight,
      recordedOn: DateTime(2026, 12, 12),
    );
    expect((await store.profiles.read())?.activityLevel, ActivityLevel.rare);
    expect((await store.profiles.read())?.goal, CalorieGoal.maintainWeight);
    expect(await store.weights.entries(), hasLength(1));

    await store.close();
    await directory.delete(recursive: true);
  });
}
