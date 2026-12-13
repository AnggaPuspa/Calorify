String formatWeightKilograms(double kilograms) {
  if (kilograms.isNaN || kilograms.isInfinite || kilograms <= 0) {
    throw FormatException(
      'Berat $kilograms tidak valid. Diharapkan angka kilogram > 0.',
    );
  }
  return kilograms.toStringAsFixed(1).replaceAll('.', ',');
}
