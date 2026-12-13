import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('65,0 kg memakai satu desimal koma', () {
    expect(formatWeightKilograms(65), '65,0');
    expect(formatWeightKilograms(66.2), '66,2');
    expect(() => formatWeightKilograms(0), throwsFormatException);
  });

  test('tren turun memakai selisih titik pertama dan terakhir', () {
    final trend = weightTrend([
      WeightEntry(day: DateTime(2026, 11, 12), kilograms: 66.2),
      WeightEntry(day: DateTime(2026, 12, 10), kilograms: 65),
    ]);
    expect(trend?.downward, isTrue);
    expect(trend?.kilograms, closeTo(1.2, 0.001));
  });

  test('teks berat koma jadi kilogram', () {
    expect(parseWeightKilograms('65,0'), 65);
    expect(parseWeightKilograms('65.3'), 65.3);
    expect(() => parseWeightKilograms('abc'), throwsFormatException);
    expect(() => parseWeightKilograms('0'), throwsFormatException);
  });

  test('tren naik kalau titik terakhir lebih berat', () {
    final trend = weightTrend([
      WeightEntry(day: DateTime(2026, 12, 4), kilograms: 50),
      WeightEntry(day: DateTime(2026, 12, 12), kilograms: 60),
    ]);
    expect(trend?.downward, isFalse);
    expect(trend?.kilograms, 10);
  });

  test('satu entri belum punya tren', () {
    expect(
      weightTrend([WeightEntry(day: DateTime(2026, 12, 10), kilograms: 65)]),
      isNull,
    );
  });
}
