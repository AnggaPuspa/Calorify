import 'package:calorify/features/weight_history/logic/weight_number_format.dart';
import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/add_weight_sheet.dart';
import '../sections/weight_hero_card.dart';
import '../sections/weight_history_card.dart';

class WeightPage extends StatelessWidget {
  const WeightPage({
    super.key,
    required this.model,
    required this.onSeeAll,
  });

  final WeightViewModel model;
  final VoidCallback onSeeAll;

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
              onPressed: () => _openAdd(context),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          WeightHeroCard(model: model),
          const SizedBox(height: AppSpacing.s24),
          WeightHistoryCard(model: model, onSeeAll: onSeeAll),
        ],
      ),
    );
  }

  Future<void> _openAdd(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.textPrimary.withValues(alpha: 0.3),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: SingleChildScrollView(
            child: AddWeightSheet(
            initialKilograms: model.latest?.kilograms,
            initialDay: DateTime.now(),
            onSave: (draft) async {
              await model.save(draft);
              if (!context.mounted) return;
              AppSnack.success(
                context,
                '${formatWeightKilograms(draft.kilograms)} kg disimpan.',
              );
            },
          ),
          ),
        );
      },
    );
  }
}
