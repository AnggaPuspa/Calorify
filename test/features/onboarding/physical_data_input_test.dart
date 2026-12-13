import 'package:calorify/features/onboarding/logic/physical_data_input.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('pria 20 tahun, 170 cm, 65 kg terbaca sebagai data fisik', () {
    final draft = readPhysicalData(
      sex: Sex.male,
      ageText: '20',
      heightText: '170',
      weightText: '65',
    );

    expect(draft.sex, Sex.male);
    expect(draft.ageYears, 20);
    expect(draft.heightCm, 170);
    expect(draft.weightKg, 65);
  });

  test('tinggi dan berat menerima koma desimal', () {
    final draft = readPhysicalData(
      sex: Sex.female,
      ageText: '20',
      heightText: '155,5',
      weightText: '48,5',
    );

    expect(draft.heightCm, 155.5);
    expect(draft.weightKg, 48.5);
  });

  test('setiap field kosong punya pesan di bawah field itu', () {
    final notes = physicalFieldNotes(
      ageText: '',
      heightText: '',
      weightText: '',
    );

    expect(notes.age, 'Masukkan umur.');
    expect(notes.height, 'Masukkan tinggi.');
    expect(notes.weight, 'Masukkan berat.');
    expect(notes.hasAny, isTrue);
  });

  test('field kosong menyuruh mengisi data', () {
    expect(
      () => readPhysicalData(
        sex: Sex.male,
        ageText: '',
        heightText: ' ',
        weightText: '',
      ),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          'Masukkan umur, tinggi, dan berat.',
        ),
      ),
    );
    expect(
      () => readPhysicalData(
        sex: Sex.male,
        ageText: '',
        heightText: '170',
        weightText: '65',
      ),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          'Masukkan umur.',
        ),
      ),
    );
  });

  test('menolak umur, tinggi, dan berat yang bukan positif', () {
    expect(
      () => readAgeYears('0'),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          contains('Umur "0"'),
        ),
      ),
    );
    expect(
      () => readBodyMeasure('abc', 'Tinggi', 'sentimeter'),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          contains('Tinggi "abc"'),
        ),
      ),
    );
  });
}
