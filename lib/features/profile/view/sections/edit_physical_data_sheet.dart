import 'package:calorify/features/profile/logic/body_profile.dart';
import 'package:calorify/features/profile/logic/physical_data_draft.dart';
import 'package:calorify/features/profile/logic/sex.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

const _sexOptions = ['Pria', 'Wanita'];

Future<void> showEditPhysicalDataSheet(
  BuildContext context, {
  required BodyProfile profile,
  required Future<void> Function(PhysicalDataDraft draft) onSave,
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
          child: EditPhysicalDataSheet(profile: profile, onSave: onSave),
        ),
      );
    },
  );
}

class EditPhysicalDataSheet extends StatefulWidget {
  const EditPhysicalDataSheet({
    super.key,
    required this.profile,
    required this.onSave,
  });

  final BodyProfile profile;
  final Future<void> Function(PhysicalDataDraft draft) onSave;

  @override
  State<EditPhysicalDataSheet> createState() => _EditPhysicalDataSheetState();
}

class _EditPhysicalDataSheetState extends State<EditPhysicalDataSheet> {
  late Sex _sex = widget.profile.sex;
  late final TextEditingController _age = TextEditingController(
    text: '${widget.profile.ageYears}',
  );
  late final TextEditingController _height = TextEditingController(
    text: _measureText(widget.profile.heightCm),
  );
  late final TextEditingController _weight = TextEditingController(
    text: _measureText(widget.profile.weightKg),
  );
  String? _ageError;
  String? _heightError;
  String? _weightError;

  @override
  void dispose() {
    _age.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: 'Data fisik',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSegmentedControl(
            options: _sexOptions,
            selectedIndex: _sex == Sex.male ? 0 : 1,
            onChanged: _selectSex,
          ),
          const SizedBox(height: AppSpacing.s16),
          _measures(),
          const SizedBox(height: AppSpacing.s16),
          const SizedBox(height: AppSpacing.s8),
          const SizedBox(height: AppSpacing.s16),
          SizedBox(
            width: double.infinity,
            child: AppButton(label: 'Simpan', onPressed: _submit),
          ),
        ],
      ),
    );
  }

  Widget _measures() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _field(
            _age,
            'Umur',
            'tahun',
            TextInputType.number,
            error: _ageError,
            onChanged: (_) => _clear('umur'),
          ),
        ),
        const SizedBox(width: AppSpacing.s8),
        Expanded(
          child: _field(
            _height,
            'Tinggi',
            'cm',
            _decimal,
            error: _heightError,
            onChanged: (_) => _clear('tinggi'),
          ),
        ),
        const SizedBox(width: AppSpacing.s8),
        Expanded(
          child: _field(
            _weight,
            'Berat',
            'kg',
            _decimal,
            error: _weightError,
            onChanged: (_) => _clear('berat'),
          ),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    String suffix,
    TextInputType keyboard, {
    required String? error,
    required ValueChanged<String> onChanged,
  }) {
    return AppInputField(
      controller: controller,
      label: label,
      suffix: suffix,
      keyboardType: keyboard,
      error: error,
      onChanged: onChanged,
    );
  }

  void _clear(String field) {
    if (field == 'umur' && _ageError == null) return;
    if (field == 'tinggi' && _heightError == null) return;
    if (field == 'berat' && _weightError == null) return;
    setState(() {
      if (field == 'umur') _ageError = null;
      if (field == 'tinggi') _heightError = null;
      if (field == 'berat') _weightError = null;
    });
  }

  void _selectSex(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _sex = index == 0 ? Sex.male : Sex.female);
  }

  Future<void> _submit() async {
    final notes = physicalFieldNotes(
      ageText: _age.text,
      heightText: _height.text,
      weightText: _weight.text,
    );
    if (notes.hasAny) {
      setState(() {
        _ageError = notes.age;
        _heightError = notes.height;
        _weightError = notes.weight;
      });
      return;
    }
    final draft = readPhysicalData(
      sex: _sex,
      ageText: _age.text,
      heightText: _height.text,
      weightText: _weight.text,
    );
    await widget.onSave(draft);
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}

const TextInputType _decimal = TextInputType.numberWithOptions(decimal: true);

String _measureText(double value) {
  if (value == value.roundToDouble()) return '${value.round()}';
  return value.toString().replaceAll('.', ',');
}
