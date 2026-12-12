int remainingCalories({
  required int calorieTarget,
  required int eatenCalories,
}) {
  if (calorieTarget <= 0) {
    throw FormatException(
      'Target kalori $calorieTarget tidak valid. Diharapkan bilangan bulat > 0.',
    );
  }
  if (eatenCalories < 0) {
    throw FormatException(
      'Total kalori makanan $eatenCalories tidak valid. '
      'Diharapkan bilangan bulat >= 0.',
    );
  }
  return calorieTarget - eatenCalories;
}
