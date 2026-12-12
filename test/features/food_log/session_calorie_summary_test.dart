import 'package:calorify/features/food_log/food_log.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('empat sesi selalu ada dan kalori dijumlah per sesi', () {
    final today = DateTime(2026, 12, 12);
    final summaries = sessionCalorieSummaries([
      MealEntry(
        id: '1',
        name: 'Nasi',
        calories: 450,
        eatenOn: today,
        session: MealSession.breakfast,
      ),
      MealEntry(
        id: '2',
        name: 'Telur',
        calories: 150,
        eatenOn: today,
        session: MealSession.breakfast,
      ),
      MealEntry(
        id: '3',
        name: 'Ayam',
        calories: 500,
        eatenOn: today,
        session: MealSession.lunch,
      ),
    ]);

    expect(summaries, hasLength(4));
    expect(summaries[0].session, MealSession.breakfast);
    expect(summaries[0].previewName, 'Nasi, Telur');
    expect(summaries[0].calories, 600);
    expect(summaries[1].previewName, 'Ayam');
    expect(summaries[2].previewName, isNull);
    expect(summaries[2].calories, 0);
    expect(summaries[3].session, MealSession.dinner);
  });

  test('kunci sesi tidak dikenal ditolak', () {
    expect(() => parseMealSession('brunch'), throwsFormatException);
    expect(parseMealSession('camilan'), MealSession.snack);
  });
}
