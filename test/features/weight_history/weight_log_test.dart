import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('riwayat terurut naik dan latest adalah tanggal terakhir', () {
    final log = WeightLog()
      ..add(WeightEntry(day: DateTime(2026, 12, 12), kilograms: 65))
      ..add(WeightEntry(day: DateTime(2026, 12, 1), kilograms: 66));

    expect(log.entries.map((entry) => entry.kilograms), [66, 65]);
    expect(log.latest?.kilograms, 65);
  });

  test('log kosong tidak punya berat terakhir', () {
    expect(WeightLog().latest, isNull);
  });

  test('menolak berat nol atau tidak terbatas', () {
    expect(
      () => WeightEntry(day: DateTime(2026, 12, 12), kilograms: 0),
      throwsFormatException,
    );
    expect(
      () => WeightEntry(day: DateTime(2026, 12, 12), kilograms: double.nan),
      throwsFormatException,
    );
  });
}
