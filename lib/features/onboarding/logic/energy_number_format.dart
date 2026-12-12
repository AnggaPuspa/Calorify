const int energyDisplayScale = 100;

String formatEnergyNumber(num value) {
  if (value.isNaN || value.isInfinite) {
    throw FormatException(
      'Angka energi $value tidak valid. Diharapkan bilangan hingga.',
    );
  }
  final hundredths = (value * energyDisplayScale).round();
  final sign = hundredths < 0 ? '-' : '';
  final abs = hundredths.abs();
  final whole = abs ~/ energyDisplayScale;
  final fraction = abs % energyDisplayScale;
  return '$sign${_groupThousands(whole)}${_fractionText(fraction)}';
}

String _fractionText(int fraction) {
  if (fraction == 0) return '';
  if (fraction % 10 == 0) return ',${fraction ~/ 10}';
  return ',${fraction.toString().padLeft(2, '0')}';
}

String _groupThousands(int whole) {
  final digits = whole.toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    final remaining = digits.length - index;
    if (index > 0 && remaining % 3 == 0) buffer.write('.');
    buffer.write(digits[index]);
  }
  return buffer.toString();
}
