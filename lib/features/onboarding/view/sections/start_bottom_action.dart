import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class StartBottomAction extends StatelessWidget {
  const StartBottomAction({
    super.key,
    required this.onStart,
    this.label = 'Mulai atur profil',
  });

  final VoidCallback onStart;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s40,
      ),
      child: SizedBox(
        width: double.infinity,
        child: AppButton(label: label, onPressed: onStart),
      ),
    );
  }
}
