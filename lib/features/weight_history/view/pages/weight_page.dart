import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/show_add_weight_sheet.dart';
import '../sections/weight_hero_card.dart';
import '../sections/weight_history_card.dart';

class WeightPage extends StatelessWidget {
  const WeightPage({
    super.key,
    required this.model,
    required this.onSeeAll,
    this.heightCm,
  });

  final WeightViewModel model;
  final VoidCallback onSeeAll;
  final double? heightCm;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s48,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      child: Column(
        children: [
          AppTopBar.root(
            title: 'Berat Badan',
            trailingAction: AppNavIconAction(
              icon: AppIconName.plus,
              onPressed: () => showAddWeightSheet(context, model),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          WeightHeroCard(model: model, heightCm: heightCm),
          const SizedBox(height: AppSpacing.s24),
          WeightHistoryCard(model: model, onSeeAll: onSeeAll),
        ],
      ),
    );
  }

}
