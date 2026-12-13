import 'package:calorify/features/food_log/logic/manual_meal_input.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class ManualMealSheet extends StatefulWidget {
  const ManualMealSheet({super.key, required this.onSave});

  final Future<void> Function(ManualMealDraft draft) onSave;

  @override
  State<ManualMealSheet> createState() => _ManualMealSheetState();
}

class _ManualMealSheetState extends State<ManualMealSheet> {
  final _name = TextEditingController();
  final _calories = TextEditingController();
  var _saveToFavorites = false;
  var _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _calories.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: 'Input manual',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppInputField(
            controller: _name,
            label: 'Nama makanan',
          ),
          const SizedBox(height: AppSpacing.s16),
          AppInputField(
            controller: _calories,
            label: 'Kalori',
            suffix: 'kkal',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.s16),
          AppCheckbox(
            value: _saveToFavorites,
            label: 'Simpan ke favorit',
            onChanged: (value) => setState(() => _saveToFavorites = value),
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.s8),
            Text(
              _error!,
              style: AppTextStyles.subhead(color: AppColors.summary),
            ),
          ],
          const SizedBox(height: AppSpacing.s16),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Simpan',
              onPressed: _saving ? null : _submit,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final draft = readManualMeal(
        nameText: _name.text,
        calorieText: _calories.text,
        saveToFavorites: _saveToFavorites,
      );
      await widget.onSave(draft);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on FormatException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.message;
        _saving = false;
      });
    }
  }
}
