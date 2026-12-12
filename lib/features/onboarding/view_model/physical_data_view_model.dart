import 'package:calorify/features/profile/profile.dart';
import 'package:material_ui/material_ui.dart';

import '../logic/physical_data_input.dart';

class PhysicalDataViewModel extends ChangeNotifier {
  PhysicalDataViewModel()
    : ageController = TextEditingController(),
      heightController = TextEditingController(),
      weightController = TextEditingController();

  final TextEditingController ageController;
  final TextEditingController heightController;
  final TextEditingController weightController;

  Sex sex = Sex.male;
  String? errorMessage;

  int get sexIndex => sex == Sex.male ? 0 : 1;

  void selectSex(int index) {
    sex = index == 0 ? Sex.male : Sex.female;
    notifyListeners();
  }

  PhysicalDataDraft? readDraft() {
    try {
      final draft = readPhysicalData(
        sex: sex,
        ageText: ageController.text,
        heightText: heightController.text,
        weightText: weightController.text,
      );
      errorMessage = null;
      notifyListeners();
      return draft;
    } on FormatException catch (error) {
      errorMessage = error.message;
      notifyListeners();
      return null;
    }
  }

  @override
  void dispose() {
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }
}
