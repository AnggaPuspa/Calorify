import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class AllWeightHistoryCard extends StatelessWidget {
  const AllWeightHistoryCard({super.key, required this.model});

  final WeightViewModel model;

  @override
  Widget build(BuildContext context) {
    final rows = model.historyRows;
    if (rows.isEmpty) return _empty();
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s20,
        vertical: AppSpacing.s4,
      ),
      children: [
        for (var index = 0; index < rows.length; index++)
          _entry(rows[index], showDivider: index != rows.length - 1),
      ],
    );
  }

  Widget _empty() {
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.all(AppSpacing.s20),
      children: [
        Text(
          'Belum ada catatan berat. Tambah lewat tombol plus.',
          style: AppTextStyles.subhead(),
        ),
      ],
    );
  }

  Widget _entry(WeightHistoryRow row, {required bool showDivider}) {
    return AppListRow(
      title: row.kilogramLabel,
      titleStyle: AppTextStyles.titleM(),
      minHeight: AppSize.listRow,
      trailingGap: AppSpacing.s8,
      showDivider: showDivider,
      trailing: _day(row.dayLabel),
    );
  }

  Widget _day(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.subhead()),
        const SizedBox(width: AppSpacing.s8),
        const AppIcon(
          AppIconName.chevronRight,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }
}
