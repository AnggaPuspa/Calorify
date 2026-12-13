import 'package:calorify/features/profile/logic/profile_summary.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/profile_body_card.dart';
import '../sections/profile_reset_card.dart';
import '../sections/profile_target_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.summary,
    this.onEditBody,
    this.onEditActivity,
    this.onEditGoal,
    this.onDelete,
  });

  final ProfileSummary? summary;
  final VoidCallback? onEditBody;
  final VoidCallback? onEditActivity;
  final VoidCallback? onEditGoal;
  final Future<void> Function()? onDelete;

  @override
  Widget build(BuildContext context) {
    final current = summary;
    if (current == null) return _empty();
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s48,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      child: Column(
        children: [
          const AppTopBar.root(title: 'Profil'),
          const SizedBox(height: AppSpacing.s16),
          ProfileTargetCard(summary: current),
          const SizedBox(height: AppSpacing.s16),
          ProfileBodyCard(
            summary: current,
            onEditBody: onEditBody,
            onEditActivity: onEditActivity,
            onEditGoal: onEditGoal,
          ),
          if (onDelete != null) ...[
            const SizedBox(height: AppSpacing.s16),
            ProfileResetCard(onDelete: onDelete!),
          ],
        ],
      ),
    );
  }

  Widget _empty() {
    return Center(
      child: Text('Profil belum tersimpan.', style: AppTextStyles.body()),
    );
  }
}
