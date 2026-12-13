import 'package:calorify/shared/format/format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Jumat 11 Desember menjadi Jum, 11 Des', () {
    expect(shortCalendarLabel(DateTime(2026, 12, 11)), 'Jum, 11 Des');
  });

  test('bulan penuh memakai nama Indonesia', () {
    expect(monthYearLabel(DateTime(2026, 12, 11)), 'Desember 2026');
  });

  test('label grafik berat hanya tanggal dan bulan', () {
    expect(shortDayMonthLabel(DateTime(2026, 11, 12)), '12 Nov');
    expect(shortDayMonthLabel(DateTime(2026, 12, 10)), '10 Des');
  });
}
