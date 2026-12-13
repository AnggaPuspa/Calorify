import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_shadow.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.r24),
          ),
          boxShadow: AppShadow.sheet,
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s24,
          AppSpacing.s8,
          AppSpacing.s24,
          AppSpacing.s24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _handle(),
            const SizedBox(height: AppSpacing.s16),
            Text(title, style: AppTextStyles.headline()),
            const SizedBox(height: AppSpacing.s16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _handle() {
    return SizedBox(
      width: double.infinity,
      height: AppSpacing.s16,
      child: Center(
        child: Container(
          width: AppSize.handleWidth,
          height: AppSize.handleHeight,
          decoration: BoxDecoration(
            color: AppColors.textSecondary,
            borderRadius: BorderRadius.circular(AppRadius.r2),
          ),
        ),
      ),
    );
  }
}
