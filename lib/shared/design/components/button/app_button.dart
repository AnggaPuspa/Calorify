import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

enum AppButtonKind { primary, text, icon }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    this.label,
    this.icon,
    this.kind = AppButtonKind.primary,
  });

  final VoidCallback? onPressed;
  final String? label;
  final AppIconName? icon;
  final AppButtonKind kind;

  @override
  Widget build(BuildContext context) {
    if (kind == AppButtonKind.icon) return _iconButton();
    if (kind == AppButtonKind.text) return _textButton();
    return _primaryButton();
  }

  Widget _primaryButton() {
    return _shell(
      height: AppSize.control56,
      radius: AppRadius.pill,
      fill: AppColors.brand,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24),
      child: _labelRow(AppColors.onBrand),
    );
  }

  Widget _textButton() {
    return _shell(
      height: AppSize.hit48,
      radius: AppRadius.r12,
      fill: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: _labelRow(AppColors.textPrimary),
    );
  }

  Widget _iconButton() {
    return _shell(
      height: AppSize.hit48,
      width: AppSize.hit48,
      radius: AppRadius.r24,
      fill: AppColors.brandTint,
      child: AppIcon(
        icon ?? AppIconName.plus,
        color: AppColors.brand,
        size: AppSize.icon20,
      ),
    );
  }

  Widget _labelRow(Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          AppIcon(icon!, color: color, size: AppSize.icon20),
          const SizedBox(width: AppSpacing.s8),
        ],
        Text(label ?? '', style: AppTextStyles.label(color: color)),
      ],
    );
  }

  Widget _shell({
    required double height,
    required double radius,
    required Color fill,
    required Widget child,
    double? width,
    EdgeInsetsGeometry padding = EdgeInsets.zero,
  }) {
    return Material(
      color: fill,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(radius),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: width ?? AppSize.hit48,
            minHeight: height,
            maxHeight: height,
          ),
          child: Padding(
            padding: padding,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
