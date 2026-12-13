import 'package:calorify/features/weight_history/logic/weight_draft.dart';
import 'package:calorify/features/weight_history/logic/weight_entry.dart';
import 'package:calorify/features/weight_history/logic/weight_number_format.dart';
import 'package:calorify/features/weight_history/logic/rising_weight_days.dart';
import 'package:calorify/features/weight_history/logic/weight_trend.dart';
import 'package:calorify/features/weight_history/storage/weight_repository.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

const int weightHistoryPreviewCount = 2;

class WeightHistoryRow {
  const WeightHistoryRow({
    required this.dayLabel,
    required this.kilogramLabel,
  });

  final String dayLabel;
  final String kilogramLabel;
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

  List<String?> get chartRiseLabels => [
    for (final day in risingWeightDays(entries))
      day == null ? null : shortDayMonthLabel(day),
  ];

  List<WeightHistoryRow> get historyRows => [
    for (final entry in entries.reversed) _row(entry),
  ];

  List<WeightHistoryRow> get previewRows =>
      historyRows.take(weightHistoryPreviewCount).toList();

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
      dayLabel: shortDayMonthLabel(entry.day),
      kilogramLabel: '${formatWeightKilograms(entry.kilograms)} kg',
    );
  }

  String? _chartLabel(WeightEntry? entry) {
    if (entry == null) return null;
    return '${shortDayMonthLabel(entry.day)} · '
        '${formatWeightKilograms(entry.kilograms)}';
  }
}
