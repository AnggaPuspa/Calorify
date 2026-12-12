import 'package:calorify/shared/format/format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Jumat 11 Desember menjadi Jum, 11 Des', () {
    expect(shortCalendarLabel(DateTime(2026, 12, 11)), 'Jum, 11 Des');
  });
}
