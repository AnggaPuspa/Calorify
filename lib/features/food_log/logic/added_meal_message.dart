import 'meal_session.dart';

String addedMealMessage(String name, MealSession session) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) {
    throw FormatException(
      'Nama makanan "$name" tidak valid. Diharapkan teks yang tidak kosong.',
    );
  }
  return '$trimmed ditambahkan ke ${session.label}.';
}
