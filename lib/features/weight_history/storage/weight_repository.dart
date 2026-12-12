import 'package:calorify/shared/storage/storage.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../logic/weight_entry.dart';

const weightTable = 'weight_entries';
const weightIdColumn = 'id';
const weightDayColumn = 'day';
const weightKilogramsColumn = 'kilograms';

const weightEntryCreateSql =
    '''
CREATE TABLE $weightTable (
  $weightIdColumn INTEGER PRIMARY KEY AUTOINCREMENT,
  $weightDayColumn TEXT NOT NULL,
  $weightKilogramsColumn REAL NOT NULL
)
''';

class WeightRepository {
  WeightRepository(this._database);

  final Database _database;

  Future<void> add(WeightEntry entry) async {
    await _database.insert(weightTable, {
      weightDayColumn: calendarDay(entry.day),
      weightKilogramsColumn: entry.kilograms,
    });
  }

  Future<List<WeightEntry>> entries() async {
    final rows = await _database.query(
      weightTable,
      orderBy: '$weightDayColumn ASC, $weightIdColumn ASC',
    );
    return rows.map(_entryFromRow).toList();
  }

  Future<WeightEntry?> latest() async {
    final rows = await _database.query(
      weightTable,
      orderBy: '$weightDayColumn DESC, $weightIdColumn DESC',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _entryFromRow(rows.first);
  }
}

WeightEntry _entryFromRow(Map<String, Object?> row) {
  final day = row[weightDayColumn];
  final kilograms = row[weightKilogramsColumn];
  if (day is! String) {
    throw FormatException(
      'Tanggal berat "$day" tidak valid. Diharapkan format YYYY-MM-DD.',
    );
  }
  return WeightEntry(
    day: parseCalendarDay(day),
    kilograms: _kilograms(kilograms),
  );
}

double _kilograms(Object? value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  throw FormatException(
    'Berat "$value" tidak valid. Diharapkan angka kilogram > 0.',
  );
}
