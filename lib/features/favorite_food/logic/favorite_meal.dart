class FavoriteMeal {
  FavoriteMeal({
    required String id,
    required String name,
    required this.calories,
  }) : id = id.trim(),
       name = name.trim() {
    if (this.id.isEmpty) {
      throw FormatException(
        'Id favorit "$id" tidak valid. Diharapkan teks yang tidak kosong.',
      );
    }
    if (this.name.isEmpty) {
      throw FormatException(
        'Nama favorit "$name" tidak valid. Diharapkan teks yang tidak kosong.',
      );
    }
    if (calories < 0) {
      throw FormatException(
        'Kalori favorit $calories tidak valid. Diharapkan bilangan bulat >= 0.',
      );
    }
  }

  final String id;
  final String name;
  final int calories;
}
