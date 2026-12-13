import 'weight_entry.dart';

class WeightTrend {
  const WeightTrend({required this.kilograms, required this.downward});

  final double kilograms;
  final bool downward;
}

WeightTrend? weightTrend(List<WeightEntry> chronological) {
  if (chronological.length < 2) return null;
  final delta =
      chronological.first.kilograms - chronological.last.kilograms;
  if (delta == 0) return null;
  return WeightTrend(kilograms: delta.abs(), downward: delta > 0);
}
