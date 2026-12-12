import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppSwipeToDelete extends StatelessWidget {
  const AppSwipeToDelete({
    super.key,
    required this.itemKey,
    required this.confirm,
    required this.child,
    this.enabled = true,
  });

  final String itemKey;
  final Future<bool> Function() confirm;
  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return Dismissible(
      key: ValueKey(itemKey),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => confirm(),
      background: _hint(),
      child: child,
    );
  }

  Widget _hint() {
    return Container(
      color: AppColors.brandTint,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24),
      child: Text(
        'Hapus',
        style: AppTextStyles.label(color: AppColors.brand),
      ),
    );
  }
}
