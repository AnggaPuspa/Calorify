import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../logic/favorite_meal.dart';

const favoriteMealTable = 'favorite_meals';
const favoriteIdColumn = 'id';
const favoriteNameColumn = 'name';
const favoriteCaloriesColumn = 'calories';

const favoriteMealCreateSql =
    '''
CREATE TABLE $favoriteMealTable (
  $favoriteIdColumn TEXT PRIMARY KEY,
  $favoriteNameColumn TEXT NOT NULL,
  $favoriteCaloriesColumn INTEGER NOT NULL
)
''';

class FavoriteMealRepository {
  FavoriteMealRepository(this._database);

  final Database _database;

  Future<List<FavoriteMeal>> meals() async {
    final rows = await _database.query(favoriteMealTable, orderBy: 'rowid ASC');
    return rows.map(_mealFromRow).toList();
  }

  Future<void> add(FavoriteMeal meal) async {
    final existing = await findById(meal.id);
    if (existing != null) {
      throw FormatException(
        'Favorit dengan id "${meal.id}" sudah ada. '
        'Diharapkan id yang belum dipakai.',
      );
    }
    await _database.insert(favoriteMealTable, {
      favoriteIdColumn: meal.id,
      favoriteNameColumn: meal.name,
      favoriteCaloriesColumn: meal.calories,
    });
  }

  Future<FavoriteMeal?> findById(String id) async {
    final rows = await _database.query(
      favoriteMealTable,
      where: '$favoriteIdColumn = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _mealFromRow(rows.first);
  }

  Future<void> remove(String id) async {
    final removed = await _database.delete(
      favoriteMealTable,
      where: '$favoriteIdColumn = ?',
      whereArgs: [id],
    );
    if (removed == 0) {
      throw FormatException(
        'Makanan favorit "$id" tidak ditemukan. '
        'Diharapkan id yang ada di daftar.',
      );
    }
  }
}

FavoriteMeal _mealFromRow(Map<String, Object?> row) {
  final id = row[favoriteIdColumn];
  final name = row[favoriteNameColumn];
  final calories = row[favoriteCaloriesColumn];
  if (id is! String || name is! String || calories is! int) {
    throw FormatException(
      'Baris favorit tidak lengkap. Diharapkan id, nama, dan kalori.',
    );
  }
  return FavoriteMeal(id: id, name: name, calories: calories);
}
