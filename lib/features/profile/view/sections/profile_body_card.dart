import 'package:calorify/features/profile/logic/profile_summary.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class ProfileBodyCard extends StatelessWidget {
  const ProfileBodyCard({super.key, required this.summary, this.onEditBody});

  final ProfileSummary summary;
  final VoidCallback? onEditBody;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      gap: AppSpacing.s8,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s20,
        AppSpacing.s20,
        AppSpacing.s8,
      ),
      children: [const AppH2('Data tubuh'), ..._rows()],
    );
  }

  List<Widget> _rows() => [
    _row(
      eyebrow: 'Jenis kelamin',
      value: summary.sexLabel,
      badge: const AppIconBadge(
        tone: AppBadgeTone.summary,
        icon: AppIconName.personOutline,
      ),
      showDivider: true,
    ),
    _row(
      eyebrow: 'Data fisik',
      value: summary.bodyLabel,
      badge: const AppIconBadge(
        tone: AppBadgeTone.weight,
        icon: AppIconName.scaleMassOutline,
      ),
      showDivider: true,
      onPressed: onEditBody,
    ),
    _row(
      eyebrow: 'Aktivitas',
      value: summary.activityLabel,
      badge: const AppIconBadge(
        tone: AppBadgeTone.energy,
        icon: AppIconName.figureWalk,
      ),
      showDivider: true,
    ),
    _row(
      eyebrow: 'Tujuan',
      value: summary.goalLabel,
      badge: const AppIconBadge(
        tone: AppBadgeTone.energy,
        icon: AppIconName.target,
      ),
      showDivider: false,
    ),
  ];

  Widget _row({
    required String eyebrow,
    required String value,
    required Widget badge,
    required bool showDivider,
    VoidCallback? onPressed,
  }) {
    return AppListRow(
      eyebrow: eyebrow,
      title: value,
      leading: badge,
      onPressed: onPressed,
      minHeight: AppSize.listRow,
      trailingGap: AppSpacing.s16,
      showDivider: showDivider,
      trailing: const AppIcon(
        AppIconName.chevronRight,
        color: AppColors.textSecondary,
      ),
    );
  }
}
