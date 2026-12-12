import 'package:calorify/features/profile/profile.dart';

class PhysicalDataDraft {
  const PhysicalDataDraft({
    required this.sex,
    required this.ageYears,
    required this.heightCm,
    required this.weightKg,
  });

  final Sex sex;
  final int ageYears;
  final double heightCm;
  final double weightKg;
}

PhysicalDataDraft readPhysicalData({
  required Sex sex,
  required String ageText,
  required String heightText,
  required String weightText,
}) {
  return PhysicalDataDraft(
    sex: sex,
    ageYears: readAgeYears(ageText),
    heightCm: readBodyMeasure(heightText, 'Tinggi', 'sentimeter'),
    weightKg: readBodyMeasure(weightText, 'Berat', 'kilogram'),
  );
}

int readAgeYears(String rawText) {
  final raw = rawText.trim();
  final age = int.tryParse(raw);
  if (age == null || age <= 0) {
    throw FormatException(
      'Umur "$raw" tidak valid. Diharapkan bilangan bulat tahun > 0.',
    );
  }
  return age;
}

double readBodyMeasure(String rawText, String name, String unit) {
  final raw = rawText.trim();
  final value = double.tryParse(raw.replaceAll(',', '.'));
  if (!_isPositiveFinite(value)) {
    throw FormatException(
      '$name "$raw" tidak valid. Diharapkan angka $unit > 0.',
    );
  }
  return value!;
}

bool _isPositiveFinite(double? value) {
  if (value == null || value.isNaN || value.isInfinite) return false;
  return value > 0;
}
