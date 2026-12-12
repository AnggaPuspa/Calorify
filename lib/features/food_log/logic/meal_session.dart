enum MealSession {
  breakfast,
  lunch,
  snack,
  dinner;

  String get storageKey {
    if (this == MealSession.breakfast) return 'sarapan';
    if (this == MealSession.lunch) return 'siang';
    if (this == MealSession.snack) return 'camilan';
    return 'malam';
  }

  String get label {
    if (this == MealSession.breakfast) return 'Sarapan';
    if (this == MealSession.lunch) return 'Siang';
    if (this == MealSession.snack) return 'Camilan';
    return 'Malam';
  }

  String get logTitle => 'Catat $label';
}

MealSession parseMealSession(String raw) {
  for (final session in MealSession.values) {
    if (session.storageKey == raw) return session;
  }
  throw FormatException(
    'Sesi makanan "$raw" tidak valid. '
    'Diharapkan sarapan, siang, camilan, atau malam.',
  );
}
