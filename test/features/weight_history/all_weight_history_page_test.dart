import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('riwayat terbaru di atas dan kembali menutup layar', (
    tester,
  ) async {
    final harness = await tester.runAsync(_openStore);
    if (harness == null) fail('Database riwayat berat gagal dibuka.');
    var closed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: AllWeightHistoryPage(
          model: harness.model,
          onBack: () => closed = true,
        ),
      ),
    );

    final newest = tester.getTopLeft(find.text('65,0 kg'));
    final oldest = tester.getTopLeft(find.text('66,2 kg'));
    expect(newest.dy, lessThan(oldest.dy));
    expect(find.text('10 Des'), findsOneWidget);

    await tester.tap(find.byType(AppNavIconAction).first);
    await tester.pump();
    expect(closed, isTrue);

    await tester.runAsync(harness.close);
  });
}

class _Harness {
  _Harness(this.directory, this.store, this.model);

  final Directory directory;
  final CalorieDatabase store;
  final WeightViewModel model;

  Future<void> close() async {
    await store.close();
    await directory.delete(recursive: true);
  }
}

Future<_Harness> _openStore() async {
  final directory = await Directory.systemTemp.createTemp('calorify');
  final path = '${directory.path}${Platform.pathSeparator}calorify.db';
  final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
  await store.open();
  await store.weights.add(
    WeightEntry(day: DateTime(2026, 11, 12), kilograms: 66.2),
  );
  await store.weights.add(
    WeightEntry(day: DateTime(2026, 12, 10), kilograms: 65),
  );
  final model = WeightViewModel(weights: store.weights);
  await model.reload();
  return _Harness(directory, store, model);
}
