import 'package:calorify/shared/format/format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('target dan TDEE memakai titik ribuan', () {
    expect(formatEnergyNumber(2007), '2.007');
    expect(formatEnergyNumber(2507), '2.507');
    expect(formatEnergyNumber(1500), '1.500');
    expect(formatEnergyNumber(507), '507');
  });

  test('BMR tidak dibulatkan dan memakai koma desimal', () {
    expect(formatEnergyNumber(1617.5), '1.617,5');
    expect(formatEnergyNumber(1187.75), '1.187,75');
  });

  test('menolak angka yang tidak hingga', () {
    expect(
      () => formatEnergyNumber(double.nan),
      throwsA(isA<FormatException>()),
    );
  });
}
