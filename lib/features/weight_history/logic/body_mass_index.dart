const bmiUnderweightCeiling = 18.5;
const bmiHealthyCeiling = 25.0;
const bmiOverweightCeiling = 30.0;

enum BmiBand { underweight, healthy, overweight, obesity }

double bodyMassIndex({required double kilograms, required double heightCm}) {
  _requireKilograms(kilograms);
  _requireCentimeters(heightCm);
  final meters = heightCm / 100;
  return kilograms / (meters * meters);
}

BmiBand bmiBand(double bmi) {
  if (bmi < bmiUnderweightCeiling) return BmiBand.underweight;
  if (bmi < bmiHealthyCeiling) return BmiBand.healthy;
  if (bmi < bmiOverweightCeiling) return BmiBand.overweight;
  return BmiBand.obesity;
}

String bmiBandLabel(BmiBand band) {
  if (band == BmiBand.underweight) return 'Berat kurang';
  if (band == BmiBand.healthy) return 'Berat sehat';
  if (band == BmiBand.overweight) return 'Berat berlebih';
  return 'Obesitas';
}

String formatBmi(double bmi) {
  return bmi.toStringAsFixed(1).replaceAll('.', ',');
}

String? bmiCaption({required double? kilograms, required double? heightCm}) {
  if (kilograms == null || heightCm == null) return null;
  final bmi = bodyMassIndex(kilograms: kilograms, heightCm: heightCm);
  return 'BMI ${formatBmi(bmi)} · ${bmiBandLabel(bmiBand(bmi))}';
}

void _requireKilograms(double kilograms) {
  if (kilograms.isNaN || kilograms.isInfinite || kilograms <= 0) {
    throw FormatException(
      'Berat $kilograms tidak valid. Diharapkan angka kilogram > 0.',
    );
  }
}

void _requireCentimeters(double heightCm) {
  if (heightCm.isNaN || heightCm.isInfinite || heightCm <= 0) {
    throw FormatException(
      'Tinggi $heightCm tidak valid. Diharapkan angka sentimeter > 0.',
    );
  }
}
