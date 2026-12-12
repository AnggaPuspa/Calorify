import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class TargetReadyIntro extends StatelessWidget {
  const TargetReadyIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppIconBadge(
          tone: AppBadgeTone.energy,
          icon: AppIconName.target,
          size: AppSize.heroBadge,
          iconSize: AppSize.icon32,
        ),
        SizedBox(height: AppSpacing.s24),
        AppH1('Target harianmu siap'),
      ],
    );
  }
}
