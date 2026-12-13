import 'package:calorify/features/profile/logic/activity_level.dart';
import 'package:calorify/features/profile/logic/profile_labels.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showEditActivitySheet(
  BuildContext context, {
  required ActivityLevel selected,
  required Future<void> Function(ActivityLevel level) onSave,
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
          child: EditActivitySheet(selected: selected, onSave: onSave),
        ),
      );
    },
  );
}

class EditActivitySheet extends StatefulWidget {
  const EditActivitySheet({
    super.key,
    required this.selected,
    required this.onSave,
  });

  final ActivityLevel selected;
  final Future<void> Function(ActivityLevel level) onSave;

  @override
  State<EditActivitySheet> createState() => _EditActivitySheetState();
}

class _EditActivitySheetState extends State<EditActivitySheet> {
  late ActivityLevel _level = widget.selected;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: 'Tingkat aktivitas',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final level in ActivityLevel.values) ...[
            _option(level),
            const SizedBox(height: AppSpacing.s8),
          ],
          const SizedBox(height: AppSpacing.s8),
          const SizedBox(height: AppSpacing.s8),
          AppButton(label: 'Simpan', onPressed: _submit),
        ],
      ),
    );
  }

  Widget _option(ActivityLevel level) {
    return AppOptionRow(
      title: activityLevelLabel(level),
      selected: level == _level,
      onPressed: () => setState(() => _level = level),
    );
  }

  Future<void> _submit() async {
    await widget.onSave(_level);
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
