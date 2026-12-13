import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tanggal hanya di titik tengah yang beratnya naik', () {
    final days = risingWeightDays([
      WeightEntry(day: DateTime(2026, 12, 4), kilograms: 50),
      WeightEntry(day: DateTime(2026, 12, 6), kilograms: 54),
      WeightEntry(day: DateTime(2026, 12, 8), kilograms: 57),
      WeightEntry(day: DateTime(2026, 12, 10), kilograms: 57),
      WeightEntry(day: DateTime(2026, 12, 11), kilograms: 52),
      WeightEntry(day: DateTime(2026, 12, 12), kilograms: 60),
    ]);

    expect(days[0], isNull);
    expect(days[1], DateTime(2026, 12, 6));
    expect(days[2], DateTime(2026, 12, 8));
    expect(days[3], isNull);
    expect(days[4], isNull);
    expect(days[5], isNull);
  });

  test('satu catatan belum punya tanggal naik', () {
    final days = risingWeightDays([
      WeightEntry(day: DateTime(2026, 12, 12), kilograms: 60),
    ]);
    expect(days, [isNull]);
  });
}
