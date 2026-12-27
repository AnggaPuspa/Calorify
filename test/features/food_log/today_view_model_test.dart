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

    final model = TodayViewModel(
      meals: store.meals,
      calorieTarget: 2007,
      day: today,
    );
    await model.reload();

    expect(model.eatenCalories, 1500);
    expect(model.remaining, 507);
    expect(model.remainingText, '507');
    expect(model.mealRows, hasLength(4));
    expect(model.mealRows.first.title, 'Sarapan');
    expect(model.mealRows.first.subtitle, 'Nasi goreng');
    expect(model.mealRows[1].title, 'Siang');
    expect(model.mealRows[1].subtitle, 'Ayam');
    expect(model.mealRows[2].calories, 0);
    expect(model.dateLabel, 'Jum, 11 Des');
    expect(model.mealRows.first.canDelete, isTrue);
    expect(model.mealRows[2].canDelete, isFalse);

    await model.removeSession(MealSession.breakfast);
    expect(model.eatenCalories, 1050);
    expect(model.mealRows.first.subtitle, isNull);
    await expectLater(
      model.removeSession(MealSession.snack),
      throwsFormatException,
    );

    await store.close();
    await directory.delete(recursive: true);
  });

  test('hapus di riwayat ikut mengosongkan Hari Ini', () async {
    final directory = await Directory.systemTemp.createTemp('calorify-sync');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final today = DateTime(2026, 12, 13);
    await store.meals.add(_meal('pagi', 'Nasi goreng', 450, today));
    await store.meals.add(_meal('siang', 'Ayam', 1050, today));
    final home = TodayViewModel(
      meals: store.meals,
      calorieTarget: 2007,
      day: today,
    );
    final history = CalorieHistoryViewModel(
      meals: store.meals,
      calorieTarget: 2007,
      today: today,
    );
    await home.reload();
    await history.reload();

    await history.removeMeal('pagi');

    expect(home.eatenCalories, 1050);
    expect(home.mealRows.first.calories, 0);
    expect(history.dayTotalCalories, 1050);

    await home.removeSession(MealSession.lunch);
    expect(home.eatenCalories, 0);
    expect(history.dayTotalCalories, 0);
    expect(history.mealRows, isEmpty);

    home.dispose();
    history.dispose();
    // Catatan baru tidak boleh menyentuh model yang sudah ditutup.
    await store.meals.add(_meal('malam', 'Mie', 300, today));
    await store.close();
    await directory.delete(recursive: true);
  });
}

MealEntry _meal(String id, String name, int calories, DateTime day) {
  return MealEntry(
    id: id,
    name: name,
    calories: calories,
    eatenOn: day,
    session: id == 'pagi' ? MealSession.breakfast : MealSession.lunch,
  );
}
