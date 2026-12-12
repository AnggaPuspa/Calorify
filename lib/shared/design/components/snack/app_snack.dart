import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

enum AppSnackKind { success, error }

class AppSnack {
  const AppSnack._();

  static void success(BuildContext context, String message) {
    show(context, message: message, kind: AppSnackKind.success);
  }

  static void error(BuildContext context, String message) {
    show(context, message: message, kind: AppSnackKind.error);
  }

  static void show(
    BuildContext context, {
    required String message,
    required AppSnackKind kind,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _fill(kind),
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(
          AppSpacing.s20,
          AppSpacing.s8,
          AppSpacing.s20,
          AppSpacing.s16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        content: Row(
          children: [
            AppIcon(_icon(kind), color: _ink(kind), size: AppSize.icon20),
            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: Text(message, style: AppTextStyles.body(color: _ink(kind))),
            ),
          ],
        ),
      ),
    );
  }

  static Color _fill(AppSnackKind kind) {
    if (kind == AppSnackKind.success) return AppColors.brandTint;
    return AppColors.fillSubtle;
  }

  static Color _ink(AppSnackKind kind) {
    if (kind == AppSnackKind.success) return AppColors.brand;
    return AppColors.textPrimary;
  }

  static AppIconName _icon(AppSnackKind kind) {
    if (kind == AppSnackKind.success) return AppIconName.checkmark;
    return AppIconName.info;
  }
}
