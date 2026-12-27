import 'package:calorify/shared/storage/storage.dart';
import 'package:sqflite/sqflite.dart';

import '../logic/meal_entry.dart';
import '../logic/meal_session.dart';
import '../logic/remaining_calories.dart';

const mealTable = 'meals';
const mealIdColumn = 'id';
const mealNameColumn = 'name';
const mealCaloriesColumn = 'calories';
const mealEatenOnColumn = 'eaten_on';
const mealSessionColumn = 'session';

const mealCreateSql =
    '''
CREATE TABLE $mealTable (
  $mealIdColumn TEXT PRIMARY KEY,
  $mealNameColumn TEXT NOT NULL,
  $mealCaloriesColumn INTEGER NOT NULL,
  $mealEatenOnColumn TEXT NOT NULL,
  $mealSessionColumn TEXT NOT NULL
)
''';

const mealSessionUpgradeSql =
    '''
ALTER TABLE $mealTable
ADD COLUMN $mealSessionColumn TEXT NOT NULL DEFAULT 'siang'
''';

class MealRepository {
  MealRepository(this._database);

  final Database _database;
  final List<Future<void> Function()> _refreshListeners = [];

  void addRefreshListener(Future<void> Function() refresh) {
    final alreadyWatching = _refreshListeners.contains(refresh);
    if (alreadyWatching) return;
    _refreshListeners.add(refresh);
  }

  void removeRefreshListener(Future<void> Function() refresh) {
    _refreshListeners.remove(refresh);
  }

  // Hari Ini dan Riwayat mendengar perubahan yang sama, jadi hapus di satu
  // layar ikut mengubah angka di layar yang lain.
  Future<void> _publishChange() async {
    final listeners = List<Future<void> Function()>.of(_refreshListeners);
    for (final refresh in listeners) {
      await refresh();
    }
  }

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
      mealSessionColumn: meal.session.storageKey,
    });
    await _publishChange();
  }

  Future<void> remove(String id) async {
    final deleted = await _database.delete(
      mealTable,
      where: '$mealIdColumn = ?',
      whereArgs: [id],
    );
    if (deleted == 0) {
      throw FormatException(
        'Makanan dengan id "$id" tidak ditemukan. '
        'Diharapkan id yang sudah tercatat.',
      );
    }
    await _publishChange();
  }

  Future<void> removeOnDay(DateTime day, MealSession session) async {
    final deleted = await _database.delete(
      mealTable,
      where: '$mealEatenOnColumn = ? AND $mealSessionColumn = ?',
      whereArgs: [calendarDay(day), session.storageKey],
    );
    if (deleted == 0) {
      throw FormatException(
        'Tidak ada makanan sesi "${session.label}" '
        'pada "${calendarDay(day)}". Diharapkan sesi yang sudah punya catatan.',
      );
    }
    await _publishChange();
  }

  Future<List<MealEntry>> mealsOn(DateTime day) async {
    return mealsBetween(day, day);
  }

  Future<List<MealEntry>> mealsBetween(DateTime start, DateTime end) async {
    if (_dateOnly(end).isBefore(_dateOnly(start))) {
      throw FormatException(
        'Rentang makanan "${calendarDay(start)}"–"${calendarDay(end)}" '
        'tidak valid. Diharapkan tanggal akhir >= tanggal awal.',
      );
    }
    final rows = await _database.query(
      mealTable,
      where: '$mealEatenOnColumn >= ? AND $mealEatenOnColumn <= ?',
      whereArgs: [calendarDay(start), calendarDay(end)],
      orderBy: '$mealEatenOnColumn ASC, rowid ASC',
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
  final session = row[mealSessionColumn];
  if (id is! String ||
      name is! String ||
      calories is! int ||
      eatenOn is! String ||
      session is! String) {
    throw FormatException(
      'Baris makanan tidak lengkap. '
      'Diharapkan id, nama, kalori, tanggal, dan sesi.',
    );
  }
  return MealEntry(
    id: id,
    name: name,
    calories: calories,
    eatenOn: parseCalendarDay(eatenOn),
    session: parseMealSession(session),
  );
}

int _total(Object? value) {
  if (value is int) return value;
  if (value is double) return value.round();
  throw FormatException(
    'Total kalori "$value" tidak valid. Diharapkan bilangan bulat >= 0.',
  );
}

DateTime _dateOnly(DateTime day) {
  return DateTime(day.year, day.month, day.day);
}
