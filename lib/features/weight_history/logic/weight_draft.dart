import 'weight_entry.dart';

class WeightDraft {
  const WeightDraft({required this.kilograms, required this.day});

  final double kilograms;
  final DateTime day;
}

double parseWeightKilograms(String raw) {
  final trimmed = raw.trim().replaceAll(',', '.');
  final kilograms = double.tryParse(trimmed);
  if (kilograms == null ||
      kilograms.isNaN ||
      kilograms.isInfinite ||
      kilograms <= 0) {
    throw FormatException(
      'Berat "$raw" tidak valid. '
      'Diharapkan angka kilogram > 0, contoh: 65,0.',
    );
  }
  return kilograms;
}

WeightDraft readWeightDraft({
  required String kilogramText,
  required DateTime day,
}) {
  return WeightDraft(
    kilograms: parseWeightKilograms(kilogramText),
    day: DateTime(day.year, day.month, day.day),
  );
}

WeightEntry weightEntryFromDraft(WeightDraft draft) {
  return WeightEntry(day: draft.day, kilograms: draft.kilograms);
}
