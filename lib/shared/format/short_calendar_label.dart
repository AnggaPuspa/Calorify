const List<String> _weekdayLabels = [
  'Sen',
  'Sel',
  'Rab',
  'Kam',
  'Jum',
  'Sab',
  'Min',
];

const List<String> _monthLabels = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

const List<String> _fullMonthLabels = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

String shortCalendarLabel(DateTime day) {
  return '${_weekdayLabels[day.weekday - 1]}, ${day.day} ${_monthLabels[day.month - 1]}';
}

String monthYearLabel(DateTime month) {
  return '${_fullMonthLabels[month.month - 1]} ${month.year}';
}

String shortDayMonthLabel(DateTime day) {
  return '${day.day} ${_monthLabels[day.month - 1]}';
}
