import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const calorieDatabaseVersion = 1;

class CalorieDatabase {
  CalorieDatabase({required this.path, DatabaseFactory? factory})
    : _factory = factory ?? databaseFactoryFfi,
      _ownsFfi = factory == null;

  final String path;
  final DatabaseFactory _factory;
  final bool _ownsFfi;

  Database? _database;
  ProfileRepository? _profiles;
  MealRepository? _meals;
  WeightRepository? _weights;
  FavoriteMealRepository? _favorites;

  ProfileRepository get profiles => _repository(_profiles);
  MealRepository get meals => _repository(_meals);
  WeightRepository get weights => _repository(_weights);
  FavoriteMealRepository get favorites => _repository(_favorites);

  Future<void> open() async {
    if (_database != null) return;
    if (_ownsFfi) sqfliteFfiInit();
    final database = await _factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: calorieDatabaseVersion,
        onCreate: (db, version) async {
          await db.execute(bodyProfileCreateSql);
          await db.execute(mealCreateSql);
          await db.execute(weightEntryCreateSql);
          await db.execute(favoriteMealCreateSql);
        },
      ),
    );
    _database = database;
    _profiles = ProfileRepository(database);
    _meals = MealRepository(database);
    _weights = WeightRepository(database);
    _favorites = FavoriteMealRepository(database);
  }

  Future<void> close() async {
    await _database?.close();
    _database = null;
    _profiles = null;
    _meals = null;
    _weights = null;
    _favorites = null;
  }
}

T _repository<T>(T? repository) {
  if (repository == null) {
    throw StateError(
      'Database belum dibuka. Panggil open() sebelum membaca data.',
    );
  }
  return repository;
}
