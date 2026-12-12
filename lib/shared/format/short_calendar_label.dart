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

String shortCalendarLabel(DateTime day) {
  return '${_weekdayLabels[day.weekday - 1]}, ${day.day} ${_monthLabels[day.month - 1]}';
}
