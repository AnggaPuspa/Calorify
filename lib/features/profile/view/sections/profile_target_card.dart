import 'package:calorify/features/profile/logic/profile_summary.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class ProfileTargetCard extends StatelessWidget {
  const ProfileTargetCard({super.key, required this.summary});

  final ProfileSummary summary;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s24,
      children: [
        _target(),
        AppStatPair(
          leading: AppStat(
            stacked: true,
            badge: const AppIconBadge(
              tone: AppBadgeTone.energy,
              icon: AppIconName.flame,
            ),
            label: 'BMR',
            value: summary.bmrText,
          ),
          trailing: AppStat(
            stacked: true,
            badge: const AppIconBadge(
              tone: AppBadgeTone.energy,
              icon: AppIconName.bolt,
            ),
            label: 'TDEE',
            value: summary.tdeeText,
          ),
        ),
      ],
    );
  }

  Widget _target() {
    final note = summary.floorNote;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppHeroMetric(
          label: 'Target kalori harian',
          value: summary.targetText,
          unit: 'kkal',
        ),
        if (note != null) ...[
          const SizedBox(height: AppSpacing.s4),
          _note(note),
        ],
      ],
    );
  }

  Widget _note(String note) {
    return Row(
      children: [
        const AppIcon(
          AppIconName.info,
          color: AppColors.textSecondary,
          size: AppSize.icon16,
        ),
        const SizedBox(width: AppSpacing.s6),
        Expanded(child: Text(note, style: AppTextStyles.caption())),
      ],
    );
  }
}
