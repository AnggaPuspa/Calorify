import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';
import '../icon_badge/app_icon_badge.dart';

enum AppSnackKind { success, error }

const _successVisible = Duration(milliseconds: 1500);
const _errorVisible = Duration(milliseconds: 4000);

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
    messenger.showSnackBar(_bar(message, kind));
  }

  static SnackBar _bar(String message, AppSnackKind kind) {
    return SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.surface,
      elevation: 0,
      duration: kind == AppSnackKind.success ? _successVisible : _errorVisible,
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.hairline),
      ),
      content: _copy(message, kind),
    );
  }

  static Widget _copy(String message, AppSnackKind kind) {
    final saved = kind == AppSnackKind.success;
    return Row(
      children: [
        AppIconBadge(
          tone: saved ? AppBadgeTone.weight : AppBadgeTone.summary,
          icon: saved ? AppIconName.checkmark : AppIconName.info,
        ),
        const SizedBox(width: AppSpacing.s16),
        Expanded(child: Text(message, style: AppTextStyles.body())),
      ],
    );
  }
}
