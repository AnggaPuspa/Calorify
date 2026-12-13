import 'package:calorify/features/profile/logic/calorie_goal.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

const _maintainSubtitle = 'Sesuai TDEE';
const _loseSubtitle = 'TDEE − 500 kkal';

Future<void> showEditGoalSheet(
  BuildContext context, {
  required CalorieGoal selected,
  required Future<void> Function(CalorieGoal goal) onSave,
}) {
  return showModalBottomSheet<void>(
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
          child: EditGoalSheet(selected: selected, onSave: onSave),
        ),
      );
    },
  );
}

class EditGoalSheet extends StatefulWidget {
  const EditGoalSheet({
    super.key,
    required this.selected,
    required this.onSave,
  });

  final CalorieGoal selected;
  final Future<void> Function(CalorieGoal goal) onSave;

  @override
  State<EditGoalSheet> createState() => _EditGoalSheetState();
}

class _EditGoalSheetState extends State<EditGoalSheet> {
  late CalorieGoal _goal = widget.selected;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: 'Tujuan',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _option(
            CalorieGoal.maintainWeight,
            'Pertahankan berat',
            _maintainSubtitle,
          ),
          const SizedBox(height: AppSpacing.s8),
          _option(CalorieGoal.loseWeight, 'Turunkan berat', _loseSubtitle),
          const SizedBox(height: AppSpacing.s8),
          const SizedBox(height: AppSpacing.s8),
          const SizedBox(height: AppSpacing.s8),
          AppButton(label: 'Simpan', onPressed: _submit),
        ],
      ),
    );
  }

  Widget _option(CalorieGoal goal, String title, String subtitle) {
    return AppOptionRow(
      title: title,
      subtitle: subtitle,
      height: AppSize.sheetRow,
      selected: goal == _goal,
      onPressed: () => setState(() => _goal = goal),
    );
  }

  Future<void> _submit() async {
    await widget.onSave(_goal);
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
