import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/show_add_weight_sheet.dart';
import '../sections/all_weight_history_card.dart';

class AllWeightHistoryPage extends StatelessWidget {
  const AllWeightHistoryPage({
    super.key,
    required this.model,
    required this.onBack,
  });

  final WeightViewModel model;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: model,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.canvas,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _bar(context),
              Expanded(child: _body()),
            ],
          ),
        );
      },
    );
  }

  Widget _bar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s8,
        AppSpacing.s40,
        AppSpacing.s8,
        0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppNavIconAction(
            icon: AppIconName.chevronLeft,
            color: AppColors.textPrimary,
            onPressed: onBack,
          ),
          AppNavIconAction(
            icon: AppIconName.plus,
            onPressed: () => showAddWeightSheet(context, model),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s4,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppH1('Semua Riwayat Berat'),
          const SizedBox(height: AppSpacing.s20),
          AllWeightHistoryCard(model: model),
        ],
      ),
    );
  }
}
