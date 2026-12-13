import 'package:calorify/features/profile/logic/profile_summary.dart';
import 'package:calorify/features/profile/storage/profile_repository.dart';
import 'package:material_ui/material_ui.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({required ProfileRepository profiles})
    : _profiles = profiles;

  final ProfileRepository _profiles;

  ProfileSummary? summary;

  Future<void> reload() async {
    final profile = await _profiles.read();
    summary = profile == null ? null : summarizeProfile(profile);
    notifyListeners();
  }
}
