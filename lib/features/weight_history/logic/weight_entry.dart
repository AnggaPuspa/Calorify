class WeightEntry {
  WeightEntry({required this.day, required this.kilograms}) {
    if (kilograms.isNaN || kilograms.isInfinite || kilograms <= 0) {
      throw FormatException(
        'Berat $kilograms tidak valid. Diharapkan angka kilogram > 0.',
      );
    }
  }

  final DateTime day;
  final double kilograms;
}
