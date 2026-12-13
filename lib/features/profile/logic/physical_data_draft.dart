import 'sex.dart';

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
  _requireFilled(
    ageText: ageText,
    heightText: heightText,
    weightText: weightText,
  );
  return PhysicalDataDraft(
    sex: sex,
    ageYears: readAgeYears(ageText),
    heightCm: readBodyMeasure(heightText, 'Tinggi', 'sentimeter'),
    weightKg: readBodyMeasure(weightText, 'Berat', 'kilogram'),
  );
}

void _requireFilled({
  required String ageText,
  required String heightText,
  required String weightText,
}) {
  final missing = <String>[
    if (ageText.trim().isEmpty) 'umur',
    if (heightText.trim().isEmpty) 'tinggi',
    if (weightText.trim().isEmpty) 'berat',
  ];
  if (missing.isEmpty) return;
  throw FormatException('Masukkan ${_fieldList(missing)}.');
}

String _fieldList(List<String> names) {
  if (names.length == 1) return names.first;
  if (names.length == 2) return '${names[0]} dan ${names[1]}';
  final earlier = names.sublist(0, names.length - 1).join(', ');
  return '$earlier, dan ${names.last}';
}

class PhysicalFieldNotes {
  const PhysicalFieldNotes({this.age, this.height, this.weight});

  final String? age;
  final String? height;
  final String? weight;

  bool get hasAny => age != null || height != null || weight != null;
}

PhysicalFieldNotes physicalFieldNotes({
  required String ageText,
  required String heightText,
  required String weightText,
}) {
  return PhysicalFieldNotes(
    age: physicalFieldMessage(() => readAgeYears(ageText)),
    height: physicalFieldMessage(
      () => readBodyMeasure(heightText, 'Tinggi', 'sentimeter'),
    ),
    weight: physicalFieldMessage(
      () => readBodyMeasure(weightText, 'Berat', 'kilogram'),
    ),
  );
}

String? physicalFieldMessage(void Function() readField) {
  try {
    readField();
    return null;
  } on FormatException catch (error) {
    return error.message;
  }
}

int readAgeYears(String rawText) {
  final raw = rawText.trim();
  if (raw.isEmpty) {
    throw const FormatException('Masukkan umur.');
  }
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
  if (raw.isEmpty) {
    throw FormatException('Masukkan ${name.toLowerCase()}.');
  }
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
