import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('riwayat hari dan bulan dibaca dari SQLite', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final today = DateTime(2026, 12, 11);
    await store.meals.add(
      MealEntry(
        id: 'pagi',
        name: 'Nasi goreng',
        calories: 450,
        eatenOn: today,
        session: MealSession.breakfast,
      ),
    );
    await store.meals.add(
      MealEntry(
        id: 'siang',
        name: 'Ayam',
        calories: 1050,
        eatenOn: today,
        session: MealSession.lunch,
      ),
    );
    await store.meals.add(
      MealEntry(
        id: 'kemarin',
        name: 'Mie',
        calories: 1980,
        eatenOn: DateTime(2026, 12, 10),
        session: MealSession.dinner,
      ),
    );

    final model = CalorieHistoryViewModel(
      meals: store.meals,
      calorieTarget: 2007,
      today: today,
    );
    await model.reload();

    expect(model.range, CalorieHistoryRange.day);
    expect(model.dateLabel, 'Jum, 11 Des');
    expect(model.dayTotalText, '1.500 kkal');
    expect(model.mealRows, hasLength(2));
    expect(model.mealRows.first.title, 'Nasi goreng');

    model.selectRange(CalorieHistoryRange.month);
    await model.reload();

    expect(model.monthTitle, 'Desember 2026');
    expect(model.averageText, '316');
    expect(model.dailyRows.first.value, '1.500 kkal');
    expect(model.dailyRows.first.meta, 'Hari ini · 2 item');
    expect(model.dailyRows.last.value, '1.980 kkal');

    model.selectRange(CalorieHistoryRange.day);
    await model.reload();
    await model.removeMeal(model.mealRows.first.id);
    expect(model.mealRows, hasLength(1));
    expect(model.dayTotalText, '1.050 kkal');

    await store.close();
    await directory.delete(recursive: true);
  });
}
