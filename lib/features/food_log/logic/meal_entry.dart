import 'meal_session.dart';

class MealEntry {
  MealEntry({
    required String id,
    required String name,
    required this.calories,
    required this.eatenOn,
    required this.session,
  }) : id = id.trim(),
       name = name.trim() {
    if (this.id.isEmpty) {
      throw FormatException(
        'Id makanan "$id" tidak valid. Diharapkan teks yang tidak kosong.',
      );
    }
    if (this.name.isEmpty) {
      throw FormatException(
        'Nama makanan "$name" tidak valid. Diharapkan teks yang tidak kosong.',
      );
    }
    if (calories < 0) {
      throw FormatException(
        'Kalori makanan $calories tidak valid. Diharapkan bilangan bulat >= 0.',
      );
    }
  }

  final String id;
  final String name;
  final int calories;
  final DateTime eatenOn;
  final MealSession session;
}
