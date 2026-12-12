String calendarDay(DateTime day) {
  final month = day.month.toString().padLeft(2, '0');
  final date = day.day.toString().padLeft(2, '0');
  return '${day.year}-$month-$date';
}

DateTime parseCalendarDay(String value) {
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value);
  if (match == null) {
    throw FormatException(
      'Tanggal "$value" tidak valid. Diharapkan format YYYY-MM-DD.',
    );
  }
  final year = int.parse(match.group(1)!);
  final month = int.parse(match.group(2)!);
  final date = int.parse(match.group(3)!);
  final parsed = DateTime(year, month, date);
  final normalized = calendarDay(parsed);
  if (normalized != value) {
    throw FormatException(
      'Tanggal "$value" tidak valid. Diharapkan tanggal kalender yang ada, contoh 2026-12-12.',
    );
  }
  return parsed;
}
