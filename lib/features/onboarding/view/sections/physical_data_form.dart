import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../../view_model/physical_data_view_model.dart';

class PhysicalDataForm extends StatelessWidget {
  const PhysicalDataForm({super.key, required this.model});

  final PhysicalDataViewModel model;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s16,
      padding: const EdgeInsets.all(AppSpacing.s20),
      children: [
        AppSegmentedControl(
          options: const ['Pria', 'Wanita'],
          selectedIndex: model.sexIndex,
          onChanged: model.selectSex,
        ),
        AppInputField(
          controller: model.ageController,
          label: 'Umur',
          placeholder: '20',
          suffix: 'tahun',
          keyboardType: TextInputType.number,
          error: model.ageError,
        ),
        AppInputField(
          controller: model.heightController,
          label: 'Tinggi',
          placeholder: '170',
          suffix: 'cm',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          error: model.heightError,
        ),
        AppInputField(
          controller: model.weightController,
          label: 'Berat',
          placeholder: '65',
          suffix: 'kg',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          error: model.weightError,
        ),
      ],
    );
  }
}
