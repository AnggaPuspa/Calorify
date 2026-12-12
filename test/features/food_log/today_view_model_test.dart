import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('sisa kalori di Hari Ini dibaca dari SQLite', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final today = DateTime(2026, 12, 11);
    await store.meals.add(
      MealEntry(id: 'pagi', name: 'Nasi goreng', calories: 450, eatenOn: today),
    );
    await store.meals.add(
      MealEntry(id: 'siang', name: 'Ayam', calories: 1050, eatenOn: today),
    );

    final model = TodayViewModel(
      meals: store.meals,
      calorieTarget: 2007,
      day: today,
    );
    await model.reload();

    expect(model.eatenCalories, 1500);
    expect(model.remaining, 507);
    expect(model.remainingText, '507');
    expect(model.mealRows, hasLength(2));
    expect(model.mealRows.first.title, 'Nasi goreng');
    expect(model.dateLabel, 'Jum, 11 Des');

    await store.close();
    await directory.delete(recursive: true);
  });
}
