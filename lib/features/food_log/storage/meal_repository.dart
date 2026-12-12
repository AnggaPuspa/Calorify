import 'package:calorify/shared/storage/storage.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../logic/meal_entry.dart';
import '../logic/remaining_calories.dart';

const mealTable = 'meals';
const mealIdColumn = 'id';
const mealNameColumn = 'name';
const mealCaloriesColumn = 'calories';
const mealEatenOnColumn = 'eaten_on';

const mealCreateSql =
    '''
CREATE TABLE $mealTable (
  $mealIdColumn TEXT PRIMARY KEY,
  $mealNameColumn TEXT NOT NULL,
  $mealCaloriesColumn INTEGER NOT NULL,
  $mealEatenOnColumn TEXT NOT NULL
)
''';

class MealRepository {
  MealRepository(this._database);

  final Database _database;

  Future<void> add(MealEntry meal) async {
    final existing = await _database.query(
      mealTable,
      columns: [mealIdColumn],
      where: '$mealIdColumn = ?',
      whereArgs: [meal.id],
      limit: 1,
    );
    if (existing.isNotEmpty) {
      throw FormatException(
        'Makanan dengan id "${meal.id}" sudah tercatat. '
        'Diharapkan id yang belum dipakai.',
      );
    }
    await _database.insert(mealTable, {
      mealIdColumn: meal.id,
      mealNameColumn: meal.name,
      mealCaloriesColumn: meal.calories,
      mealEatenOnColumn: calendarDay(meal.eatenOn),
    });
  }

  Future<List<MealEntry>> mealsOn(DateTime day) async {
    final rows = await _database.query(
      mealTable,
      where: '$mealEatenOnColumn = ?',
      whereArgs: [calendarDay(day)],
      orderBy: 'rowid ASC',
    );
    return rows.map(_mealFromRow).toList();
  }

  Future<int> totalCaloriesOn(DateTime day) async {
    final rows = await _database.rawQuery(
      'SELECT COALESCE(SUM($mealCaloriesColumn), 0) AS total '
      'FROM $mealTable WHERE $mealEatenOnColumn = ?',
      [calendarDay(day)],
    );
    return _total(rows.first['total']);
  }

  Future<int> remainingOn(DateTime day, int calorieTarget) async {
    final eaten = await totalCaloriesOn(day);
    return remainingCalories(
      calorieTarget: calorieTarget,
      eatenCalories: eaten,
    );
  }
}

MealEntry _mealFromRow(Map<String, Object?> row) {
  final id = row[mealIdColumn];
  final name = row[mealNameColumn];
  final calories = row[mealCaloriesColumn];
  final eatenOn = row[mealEatenOnColumn];
  if (id is! String ||
      name is! String ||
      calories is! int ||
      eatenOn is! String) {
    throw FormatException(
      'Baris makanan tidak lengkap. Diharapkan id, nama, kalori, dan tanggal.',
    );
  }
  return MealEntry(
    id: id,
    name: name,
    calories: calories,
    eatenOn: parseCalendarDay(eatenOn),
  );
}

int _total(Object? value) {
  if (value is int) return value;
  if (value is double) return value.round();
  throw FormatException(
    'Total kalori "$value" tidak valid. Diharapkan bilangan bulat >= 0.',
  );
}
