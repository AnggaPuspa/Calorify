import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'calorie_database.dart';

const calorieStoreFileName = 'calorify.db';

Future<CalorieDatabase> openCalorieStore({
  String? path,
  DatabaseFactory? factory,
}) async {
  final resolved = path ?? p.join(await getDatabasesPath(), calorieStoreFileName);
  final store = CalorieDatabase(path: resolved, factory: factory);
  await store.open();
  return store;
}
