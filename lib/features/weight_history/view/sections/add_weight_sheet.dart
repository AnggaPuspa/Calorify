import 'package:calorify/features/weight_history/logic/weight_draft.dart';
import 'package:calorify/features/weight_history/logic/weight_number_format.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

class AddWeightSheet extends StatefulWidget {
  const AddWeightSheet({
    super.key,
    required this.onSave,
    this.initialKilograms,
    this.initialDay,
  });

  final Future<void> Function(WeightDraft draft) onSave;
  final double? initialKilograms;
  final DateTime? initialDay;

  @override
  State<AddWeightSheet> createState() => _AddWeightSheetState();
}

class _AddWeightSheetState extends State<AddWeightSheet> {
  late final TextEditingController _kilograms;
  late final TextEditingController _dayLabel;
  late DateTime _day;
  String? _error;

  @override
  void initState() {
    super.initState();
    _day = widget.initialDay ?? DateTime.now();
    final seed = widget.initialKilograms;
    _kilograms = TextEditingController(
      text: seed == null ? '' : formatWeightKilograms(seed),
    );
    _dayLabel = TextEditingController(text: shortCalendarLabel(_day));
  }

  @override
  void dispose() {
    _kilograms.dispose();
    _dayLabel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: 'Tambah berat',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppInputField(
            controller: _kilograms,
            label: 'Berat badan',
            suffix: 'kg',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: AppSpacing.s16),
          AppInputField(
            controller: _dayLabel,
            label: 'Tanggal',
            readOnly: true,
            onTap: _pickDay,
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.s8),
            Text(
              _error!,
              style: AppTextStyles.subhead(color: AppColors.summary),
            ),
          ],
          const SizedBox(height: AppSpacing.s24),
          SizedBox(
            width: double.infinity,
            child: AppButton(label: 'Simpan', onPressed: _submit),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDay() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    var initial = DateTime(_day.year, _day.month, _day.day);
    if (initial.isAfter(today)) initial = today;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(today.year - 5, today.month, today.day),
      lastDate: today,
      useRootNavigator: true,
    );
    if (picked == null) return;
    setState(() {
      _day = picked;
      _dayLabel.text = shortCalendarLabel(_day);
    });
  }

  Future<void> _submit() async {
    try {
      final draft = readWeightDraft(
        kilogramText: _kilograms.text,
        day: _day,
      );
      await widget.onSave(draft);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on FormatException catch (error) {
      setState(() => _error = error.message);
    }
  }
}
