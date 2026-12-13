import 'package:calorify/features/profile/logic/profile_summary.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class ProfileBodyCard extends StatelessWidget {
  const ProfileBodyCard({
    super.key,
    required this.summary,
    this.onEditBody,
    this.onEditActivity,
    this.onEditGoal,
  });

  final ProfileSummary summary;
  final VoidCallback? onEditBody;
  final VoidCallback? onEditActivity;
  final VoidCallback? onEditGoal;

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

  List<Widget> _rows() => [..._measuredRows(), _goalRow()];

  List<Widget> _measuredRows() => [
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
      showChevron: true,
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
      showChevron: true,
      onPressed: onEditActivity,
    ),
  ];

  Widget _goalRow() {
    return _row(
      eyebrow: 'Tujuan',
      value: summary.goalLabel,
      badge: const AppIconBadge(
        tone: AppBadgeTone.energy,
        icon: AppIconName.target,
      ),
      showDivider: false,
      showChevron: true,
      onPressed: onEditGoal,
    );
  }

  Widget _row({
    required String eyebrow,
    required String value,
    required Widget badge,
    required bool showDivider,
    bool showChevron = false,
    VoidCallback? onPressed,
  }) {
    return AppListRow(
      eyebrow: eyebrow,
      title: value,
      leading: badge,
      trailing: showChevron ? const _BodyChevron() : null,
      onPressed: onPressed,
      minHeight: AppSize.listRow,
      showDivider: showDivider,
    );
  }
}

class _BodyChevron extends StatelessWidget {
  const _BodyChevron();

  @override
  Widget build(BuildContext context) {
    return const AppIcon(
      AppIconName.chevronRight,
      color: AppColors.textSecondary,
    );
  }
}
