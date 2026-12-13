import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('BMI dewasa memakai kg dibagi tinggi kuadrat', () {
    expect(
      bodyMassIndex(kilograms: 60, heightCm: 170),
      closeTo(20.761, 0.001),
    );
    expect(
      bmiCaption(kilograms: 60, heightCm: 170),
      'BMI 20,8 · Berat sehat',
    );
    expect(
      bmiCaption(kilograms: 80, heightCm: 170),
      'BMI 27,7 · Berat berlebih',
    );
    expect(
      bmiCaption(kilograms: 90, heightCm: 170),
      'BMI 31,1 · Obesitas',
    );
    expect(
      bmiCaption(kilograms: 50, heightCm: 170),
      'BMI 17,3 · Berat kurang',
    );
    expect(bmiCaption(kilograms: null, heightCm: 170), isNull);
    expect(
      () => bodyMassIndex(kilograms: 60, heightCm: 0),
      throwsFormatException,
    );
  });

  test('batas CDC 18,5 sehat, 25 berlebih, dan 30 obesitas', () {
    expect(bmiBand(18.49), BmiBand.underweight);
    expect(bmiBand(18.5), BmiBand.healthy);
    expect(bmiBand(24.9), BmiBand.healthy);
    expect(bmiBand(25), BmiBand.overweight);
    expect(bmiBand(29.9), BmiBand.overweight);
    expect(bmiBand(30), BmiBand.obesity);
  });
}
