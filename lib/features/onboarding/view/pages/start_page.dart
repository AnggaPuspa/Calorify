import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/start_bottom_action.dart';
import '../sections/start_highlights_section.dart';
import '../sections/start_intro_section.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _body()),
          StartBottomAction(onStart: onStart),
        ],
      ),
    );
  }

  Widget _body() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s120,
        AppSpacing.s20,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StartIntroSection(),
          SizedBox(height: AppSpacing.s40),
          StartHighlightsSection(),
        ],
      ),
    );
  }
}
