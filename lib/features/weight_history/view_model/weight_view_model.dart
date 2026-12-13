import 'package:calorify/features/weight_history/logic/weight_draft.dart';
import 'package:calorify/features/weight_history/logic/weight_entry.dart';
import 'package:calorify/features/weight_history/logic/weight_number_format.dart';
import 'package:calorify/features/weight_history/logic/weight_trend.dart';
import 'package:calorify/features/weight_history/storage/weight_repository.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

const int weightHistoryPreviewCount = 2;

class WeightHistoryRow {
  const WeightHistoryRow({required this.title, required this.value});

  final String title;
  final String value;
}

class WeightViewModel extends ChangeNotifier {
  WeightViewModel({required WeightRepository weights}) : _weights = weights;

  final WeightRepository _weights;

  List<WeightEntry> entries = const [];

  WeightEntry? get latest => entries.isEmpty ? null : entries.last;

  String get latestText {
    final current = latest;
    if (current == null) return '—';
    return formatWeightKilograms(current.kilograms);
  }

  WeightTrend? get trend => weightTrend(entries);

  String? get trendLabel {
    final current = trend;
    if (current == null) return null;
    return '${formatWeightKilograms(current.kilograms)} kg';
  }

  List<double> get chartValues => [
    for (final entry in entries) entry.kilograms,
  ];

  String? get chartStartLabel {
    if (entries.isEmpty) return null;
    return _chartLabel(entries.first);
  }

  String? get chartEndLabel {
    if (entries.isEmpty) return null;
    return _chartLabel(entries.last);
  }

  List<WeightHistoryRow> get previewRows {
    final newest = entries.reversed.take(weightHistoryPreviewCount);
    return [for (final entry in newest) _row(entry)];
  }

  String get seeAllLabel => 'Lihat semua (${entries.length})';

  Future<void> reload() async {
    entries = await _weights.entries();
    notifyListeners();
  }

  Future<void> save(WeightDraft draft) async {
    await _weights.add(weightEntryFromDraft(draft));
    await reload();
  }

  WeightHistoryRow _row(WeightEntry entry) {
    return WeightHistoryRow(
      title: shortDayMonthLabel(entry.day),
      value: '${formatWeightKilograms(entry.kilograms)} kg',
    );
  }

  String? _chartLabel(WeightEntry? entry) {
    if (entry == null) return null;
    return '${shortDayMonthLabel(entry.day)} · '
        '${formatWeightKilograms(entry.kilograms)}';
  }
}
