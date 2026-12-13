import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class ProfileResetCard extends StatelessWidget {
  const ProfileResetCard({super.key, required this.onDelete});

  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s8,
      ),
      children: [_row(context)],
    );
  }

  Widget _row(BuildContext context) {
    return AppListRow(
      eyebrow: 'Hapus data',
      title: 'Mulai dari awal',
      leading: const AppIconBadge(
        tone: AppBadgeTone.summary,
        icon: AppIconName.undo,
      ),
      trailing: const AppIcon(
        AppIconName.chevronRight,
        color: AppColors.textSecondary,
      ),
      onPressed: () => _confirm(context),
      minHeight: AppSize.listRow,
    );
  }

  Future<void> _confirm(BuildContext context) async {
    final confirmed = await AppConfirmDialog.show(
      context,
      title: 'Hapus semua data?',
      message:
          'Profil, makanan, dan berat akan dihapus. Pengaturan mulai dari awal.',
    );
    if (!confirmed) return;
    await onDelete();
  }
}
