import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class StartIntroSection extends StatelessWidget {
  const StartIntroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppIconBadge(
          tone: AppBadgeTone.energy,
          icon: AppIconName.flame,
          size: AppSize.heroBadge,
          iconSize: AppSize.icon32,
        ),
        SizedBox(height: AppSpacing.s24),
        AppH1('Kalori Harian'),
        SizedBox(height: AppSpacing.s8),
        _StartSubtitle(),
      ],
    );
  }
}

class _StartSubtitle extends StatelessWidget {
  const _StartSubtitle();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Atur profil untuk hitung target harianmu',
      style: AppTextStyles.body(color: AppColors.textSecondary),
    );
  }
}
