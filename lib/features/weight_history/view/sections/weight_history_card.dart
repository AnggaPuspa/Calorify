import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class WeightHistoryCard extends StatelessWidget {
  const WeightHistoryCard({
    super.key,
    required this.model,
    required this.onSeeAll,
  });

  final WeightViewModel model;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final rows = model.previewRows;
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s20,
        AppSpacing.s20,
        0,
      ),
      children: [
        const AppH2('Riwayat'),
        const SizedBox(height: AppSpacing.s4),
        if (rows.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s20),
            child: Text(
              'Belum ada catatan berat. Tambah lewat tombol plus.',
              style: AppTextStyles.subhead(),
            ),
          )
        else ...[
          for (final row in rows)
            AppWeightListRow(
              title: row.dayLabel,
              value: row.kilogramLabel,
            ),
          AppListRow(
            title: model.seeAllLabel,
            minHeight: AppSize.listRow,
            trailing: const AppIcon(
              AppIconName.chevronRight,
              color: AppColors.textSecondary,
            ),
            onPressed: onSeeAll,
          ),
        ],
      ],
    );
  }
}
