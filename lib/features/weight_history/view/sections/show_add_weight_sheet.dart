import 'package:calorify/features/weight_history/logic/weight_draft.dart';
import 'package:calorify/features/weight_history/logic/weight_number_format.dart';
import 'package:calorify/features/weight_history/view_model/weight_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import 'add_weight_sheet.dart';

Future<void> showAddWeightSheet(
  BuildContext context,
  WeightViewModel model,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.3),
    builder: (sheetContext) => _sheet(sheetContext, context, model),
  );
}

Widget _sheet(
  BuildContext sheetContext,
  BuildContext hostContext,
  WeightViewModel model,
) {
  return Padding(
    padding: EdgeInsets.only(
      bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
    ),
    child: SingleChildScrollView(
      child: AddWeightSheet(
        initialKilograms: model.latest?.kilograms,
        initialDay: DateTime.now(),
        onSave: (draft) => _save(hostContext, model, draft),
      ),
    ),
  );
}

Future<void> _save(
  BuildContext context,
  WeightViewModel model,
  WeightDraft draft,
) async {
  await model.save(draft);
  if (!context.mounted) return;
  AppSnack.success(
    context,
    '${formatWeightKilograms(draft.kilograms)} kg disimpan.',
  );
}
