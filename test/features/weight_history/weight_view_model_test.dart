import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('Hari Ini berat menampilkan dua riwayat terbaru dari SQLite', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    await store.weights.add(
      WeightEntry(day: DateTime(2026, 11, 12), kilograms: 66.2),
    );
    await store.weights.add(
      WeightEntry(day: DateTime(2026, 12, 3), kilograms: 65.3),
    );
    await store.weights.add(
      WeightEntry(day: DateTime(2026, 12, 10), kilograms: 65),
    );

    final model = WeightViewModel(weights: store.weights);
    await model.reload();

    expect(model.latestText, '65,0');
    expect(model.trendLabel, '1,2 kg');
    expect(model.trend?.downward, isTrue);
    expect(model.chartStartLabel, '12 Nov · 66,2');
    expect(model.chartEndLabel, '10 Des · 65,0');
    expect(model.previewRows.map((row) => row.dayLabel), ['10 Des', '3 Des']);
    expect(model.historyRows.map((row) => row.dayLabel), [
      '10 Des',
      '3 Des',
      '12 Nov',
    ]);
    expect(model.historyRows.first.kilogramLabel, '65,0 kg');
    expect(model.seeAllLabel, 'Lihat semua (3)');

    await model.save(
      readWeightDraft(
        kilogramText: '64,8',
        day: DateTime(2026, 12, 12),
      ),
    );
    expect(model.latestText, '64,8');
    expect(model.seeAllLabel, 'Lihat semua (4)');

    await store.close();
    await directory.delete(recursive: true);
  });
}
