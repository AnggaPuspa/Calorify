import 'package:calorify/features/profile/profile.dart';
import 'package:material_ui/material_ui.dart';

class PhysicalDataViewModel extends ChangeNotifier {
  PhysicalDataViewModel()
    : ageController = TextEditingController(),
      heightController = TextEditingController(),
      weightController = TextEditingController() {
    ageController.addListener(() => _forget('umur'));
    heightController.addListener(() => _forget('tinggi'));
    weightController.addListener(() => _forget('berat'));
  }

  final TextEditingController ageController;
  final TextEditingController heightController;
  final TextEditingController weightController;

  Sex sex = Sex.male;
  String? ageError;
  String? heightError;
  String? weightError;
  var _alive = true;

  int get sexIndex => sex == Sex.male ? 0 : 1;

  void selectSex(int index) {
    sex = index == 0 ? Sex.male : Sex.female;
    notifyListeners();
  }

  PhysicalDataDraft? readDraft() {
    final notes = physicalFieldNotes(
      ageText: ageController.text,
      heightText: heightController.text,
      weightText: weightController.text,
    );
    ageError = notes.age;
    heightError = notes.height;
    weightError = notes.weight;
    notifyListeners();
    if (notes.hasAny) return null;
    return readPhysicalData(
      sex: sex,
      ageText: ageController.text,
      heightText: heightController.text,
      weightText: weightController.text,
    );
  }

  void _forget(String field) {
    if (!_alive) return;
    if (field == 'umur' && ageError != null) {
      ageError = null;
    } else if (field == 'tinggi' && heightError != null) {
      heightError = null;
    } else if (field == 'berat' && weightError != null) {
      weightError = null;
    } else {
      return;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _alive = false;
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }
}
