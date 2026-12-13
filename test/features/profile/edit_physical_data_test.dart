import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('data fisik baru tetap memakai aktivitas dan tujuan lama', () async {
    final harness = await _openStore();
    final model = ProfileViewModel(profiles: harness.store.profiles);
    await model.reload();

    final target = await model.savePhysicalData(
      const PhysicalDataDraft(
        sex: Sex.female,
        ageYears: 21,
        heightCm: 160,
        weightKg: 50,
      ),
    );

    expect(model.profile?.sex, Sex.female);
    expect(model.profile?.activityLevel, ActivityLevel.moderate);
    expect(model.profile?.goal, CalorieGoal.loseWeight);
    expect(model.summary?.bodyLabel, '21 th · 160 cm · 50 kg');
    expect(target, isNotNull);

    await harness.close();
  });

  testWidgets('sheet data fisik mengirim umur baru', (tester) async {
    PhysicalDataDraft? saved;
    await tester.pumpWidget(_sheetApp(onSave: (draft) async => saved = draft));

    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('20'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '21');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(saved?.ageYears, 21);
    expect(saved?.sex, Sex.male);
  });

  testWidgets('ganti kelamin saat field fokus tetap menyimpan wanita', (
    tester,
  ) async {
    PhysicalDataDraft? saved;
    await tester.binding.setSurfaceSize(const Size(442, 980));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_sheetApp(onSave: (draft) async => saved = draft));
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('tahun'));
    await tester.pump();
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();

    await tester.tap(find.text('Wanita'));
    await tester.pump();
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(saved?.sex, Sex.female);
  });

  testWidgets('umur kosong tetap di sheet', (tester) async {
    var saved = false;
    await tester.pumpWidget(_sheetApp(onSave: (_) async => saved = true));
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(saved, isFalse);
    expect(find.textContaining('Umur "" tidak valid'), findsOneWidget);
  });
}

Widget _sheetApp({
  required Future<void> Function(PhysicalDataDraft draft) onSave,
}) {
  return MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (context) {
          return TextButton(
            onPressed: () {
              showEditPhysicalDataSheet(
                context,
                profile: _male(),
                onSave: onSave,
              );
            },
            child: const Text('Buka'),
          );
        },
      ),
    ),
  );
}

BodyProfile _male() {
  return BodyProfile(
    sex: Sex.male,
    ageYears: 20,
    heightCm: 170,
    weightKg: 65,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}

class _Harness {
  _Harness(this.directory, this.store);

  final Directory directory;
  final CalorieDatabase store;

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
  await store.profiles.save(_male());
  return _Harness(directory, store);
}
