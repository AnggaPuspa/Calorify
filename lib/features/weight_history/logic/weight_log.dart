import 'weight_entry.dart';

class WeightLog {
  final List<WeightEntry> _entries = [];

  void add(WeightEntry entry) {
    _entries.add(entry);
  }

  List<WeightEntry> get entries {
    final sorted = [..._entries]..sort((a, b) => a.day.compareTo(b.day));
    return List.unmodifiable(sorted);
  }

  WeightEntry? get latest {
    if (_entries.isEmpty) return null;
    return entries.last;
  }
}
