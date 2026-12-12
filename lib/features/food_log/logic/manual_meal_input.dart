class ManualMealDraft {
  const ManualMealDraft({
    required this.name,
    required this.calories,
    required this.saveToFavorites,
  });

  final String name;
  final int calories;
  final bool saveToFavorites;
}

ManualMealDraft readManualMeal({
  required String nameText,
  required String calorieText,
  required bool saveToFavorites,
}) {
  final name = nameText.trim();
  if (name.isEmpty) {
    throw FormatException(
      'Nama makanan "$nameText" tidak valid. '
      'Diharapkan teks yang tidak kosong, contoh: Nasi goreng.',
    );
  }
  final raw = calorieText.trim().replaceAll('.', '');
  final calories = int.tryParse(raw);
  if (calories == null || calories < 0) {
    throw FormatException(
      'Kalori "$calorieText" tidak valid. '
      'Diharapkan bilangan bulat kkal >= 0, contoh: 450.',
    );
  }
  return ManualMealDraft(
    name: name,
    calories: calories,
    saveToFavorites: saveToFavorites,
  );
}

String favoriteIdFromName(String name) {
  final slug = name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '-');
  if (slug.isEmpty) {
    throw FormatException(
      'Nama favorit "$name" tidak valid. Diharapkan teks yang tidak kosong.',
    );
  }
  return slug;
}
