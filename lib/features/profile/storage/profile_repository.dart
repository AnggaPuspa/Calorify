import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../logic/activity_level.dart';
import '../logic/body_profile.dart';
import '../logic/calorie_goal.dart';
import '../logic/sex.dart';

const bodyProfileTable = 'body_profile';
const bodyProfileIdColumn = 'id';
const bodyProfileSexColumn = 'sex';
const bodyProfileAgeColumn = 'age_years';
const bodyProfileHeightColumn = 'height_cm';
const bodyProfileWeightColumn = 'weight_kg';
const bodyProfileActivityColumn = 'activity_level';
const bodyProfileGoalColumn = 'goal';
const singleProfileId = 1;

const bodyProfileCreateSql =
    '''
CREATE TABLE $bodyProfileTable (
  $bodyProfileIdColumn INTEGER PRIMARY KEY CHECK ($bodyProfileIdColumn = $singleProfileId),
  $bodyProfileSexColumn TEXT NOT NULL,
  $bodyProfileAgeColumn INTEGER NOT NULL,
  $bodyProfileHeightColumn REAL NOT NULL,
  $bodyProfileWeightColumn REAL NOT NULL,
  $bodyProfileActivityColumn TEXT NOT NULL,
  $bodyProfileGoalColumn TEXT NOT NULL
)
''';

class ProfileRepository {
  ProfileRepository(this._database);

  final Database _database;

  Future<BodyProfile?> read() async {
    final rows = await _database.query(
      bodyProfileTable,
      where: '$bodyProfileIdColumn = ?',
      whereArgs: [singleProfileId],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _profileFromRow(rows.first);
  }

  Future<void> save(BodyProfile profile) async {
    await _database.rawInsert(
      '''
      INSERT INTO $bodyProfileTable (
        $bodyProfileIdColumn,
        $bodyProfileSexColumn,
        $bodyProfileAgeColumn,
        $bodyProfileHeightColumn,
        $bodyProfileWeightColumn,
        $bodyProfileActivityColumn,
        $bodyProfileGoalColumn
      ) VALUES (?, ?, ?, ?, ?, ?, ?)
      ON CONFLICT($bodyProfileIdColumn) DO UPDATE SET
        $bodyProfileSexColumn = excluded.$bodyProfileSexColumn,
        $bodyProfileAgeColumn = excluded.$bodyProfileAgeColumn,
        $bodyProfileHeightColumn = excluded.$bodyProfileHeightColumn,
        $bodyProfileWeightColumn = excluded.$bodyProfileWeightColumn,
        $bodyProfileActivityColumn = excluded.$bodyProfileActivityColumn,
        $bodyProfileGoalColumn = excluded.$bodyProfileGoalColumn
      ''',
      [
        singleProfileId,
        profile.sex.name,
        profile.ageYears,
        profile.heightCm,
        profile.weightKg,
        profile.activityLevel.name,
        profile.goal.name,
      ],
    );
  }
}

BodyProfile _profileFromRow(Map<String, Object?> row) {
  return BodyProfile(
    sex: _sexFromName(_text(row, bodyProfileSexColumn)),
    ageYears: _int(row, bodyProfileAgeColumn),
    heightCm: _double(row, bodyProfileHeightColumn),
    weightKg: _double(row, bodyProfileWeightColumn),
    activityLevel: _activityFromName(_text(row, bodyProfileActivityColumn)),
    goal: _goalFromName(_text(row, bodyProfileGoalColumn)),
  );
}

Sex _sexFromName(String value) {
  if (value == Sex.male.name) return Sex.male;
  if (value == Sex.female.name) return Sex.female;
  throw FormatException(
    'Jenis kelamin "$value" tidak valid. Diharapkan male atau female.',
  );
}

ActivityLevel _activityFromName(String value) {
  for (final level in ActivityLevel.values) {
    if (level.name == value) return level;
  }
  throw FormatException(
    'Aktivitas "$value" tidak valid. Diharapkan rare, light, moderate, atau heavy.',
  );
}

CalorieGoal _goalFromName(String value) {
  for (final goal in CalorieGoal.values) {
    if (goal.name == value) return goal;
  }
  throw FormatException(
    'Tujuan "$value" tidak valid. Diharapkan loseWeight, maintainWeight, atau gainWeight.',
  );
}

String _text(Map<String, Object?> row, String column) {
  final value = row[column];
  if (value is String) return value;
  throw FormatException('Kolom $column bernilai "$value". Diharapkan teks.');
}

int _int(Map<String, Object?> row, String column) {
  final value = row[column];
  if (value is int) return value;
  throw FormatException(
    'Kolom $column bernilai "$value". Diharapkan bilangan bulat.',
  );
}

double _double(Map<String, Object?> row, String column) {
  final value = row[column];
  if (value is double) return value;
  if (value is int) return value.toDouble();
  throw FormatException('Kolom $column bernilai "$value". Diharapkan angka.');
}
