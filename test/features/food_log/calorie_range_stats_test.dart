import 'package:calorify/features/food_log/food_log.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final start = DateTime(2026, 12, 1);
  final end = DateTime(2026, 12, 11);

  test('rata-rata harian membagi total ke seluruh hari rentang', () {
    final stats = buildCalorieRangeStats(
      meals: [
        _meal('a', 1500, DateTime(2026, 12, 11)),
        _meal('b', 1980, DateTime(2026, 12, 10)),
        _meal('c', 2127, DateTime(2026, 12, 9)),
        _meal('d', 1840, DateTime(2026, 12, 8)),
      ],
      calorieTarget: 2007,
      rangeStart: start,
      rangeEnd: end,
    );

    expect(stats.daysCounted, 11);
    expect(stats.averageDailyCalories, 677);
    expect(stats.daysOnTarget, 10);
    expect(stats.loggedDaysNewestFirst.first.calories, 1500);
    expect(stats.chartBars.map((bar) => bar.label), [
      '5',
      '6',
      '7',
      '8',
      '9',
      '10',
      '11',
    ]);
    expect(stats.chartBars.last.calories, 1500);
  });

  test('hari tanpa makanan tetap masuk grafik dan dihitung sesuai target', () {
    final stats = buildCalorieRangeStats(
      meals: [_meal('pagi', 2500, DateTime(2026, 12, 11))],
      calorieTarget: 2007,
      rangeStart: DateTime(2026, 12, 10),
      rangeEnd: DateTime(2026, 12, 11),
    );

    expect(stats.daysOnTarget, 1);
    expect(stats.chartBars.first.calories, 0);
    expect(stats.chartBars.last.calories, 2500);
  });

  test('rentang terbalik ditolak', () {
    expect(
      () => buildCalorieRangeStats(
        meals: const [],
        calorieTarget: 2007,
        rangeStart: DateTime(2026, 12, 11),
        rangeEnd: DateTime(2026, 12, 1),
      ),
      throwsFormatException,
    );
  });

  test('batas bulan berjalan dipotong sampai hari ini', () {
    final bounds = calorieHistoryBounds(
      range: CalorieHistoryRange.month,
      focusedDay: DateTime(2026, 12, 11),
      today: DateTime(2026, 12, 11),
    );
    expect(bounds.start, DateTime(2026, 12, 1));
    expect(bounds.end, DateTime(2026, 12, 11));
  });
}

MealEntry _meal(String id, int calories, DateTime day) {
  return MealEntry(
    id: id,
    name: 'Makan',
    calories: calories,
    eatenOn: day,
    session: MealSession.lunch,
  );
}
