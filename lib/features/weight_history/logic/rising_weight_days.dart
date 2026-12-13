import 'weight_entry.dart';

List<DateTime?> risingWeightDays(List<WeightEntry> chronological) {
  return [
    for (var index = 0; index < chronological.length; index++)
      _risingDay(chronological, index),
  ];
}

DateTime? _risingDay(List<WeightEntry> entries, int index) {
  if (index <= 0 || index >= entries.length - 1) return null;
  final current = entries[index].kilograms;
  final previous = entries[index - 1].kilograms;
  if (current <= previous) return null;
  return entries[index].day;
}
