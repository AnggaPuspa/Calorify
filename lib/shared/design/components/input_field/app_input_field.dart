import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppInputField extends StatelessWidget {
  const AppInputField({
    super.key,
    required this.controller,
    this.label,
    this.placeholder,
    this.suffix,
    this.leading,
    this.onChanged,
    this.onTap,
    this.keyboardType,
    this.readOnly = false,
  });

  final TextEditingController controller;
  final String? label;
  final String? placeholder;
  final String? suffix;
  final AppIconName? leading;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: AppTextStyles.subhead()),
          const SizedBox(height: AppSpacing.s8),
        ],
        _field(),
      ],
    );
  }

  Widget _field() {
    final field = Container(
      height: AppSize.control56,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: AppColors.textSecondary,
          width: AppSize.hairline,
        ),
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            AppIcon(leading!, color: AppColors.textSecondary, size: AppSize.icon20),
            const SizedBox(width: AppSpacing.s8),
          ],
          Expanded(child: _editor()),
          if (suffix != null) ...[
            const SizedBox(width: AppSpacing.s8),
            Text(suffix!, style: AppTextStyles.body(color: AppColors.textSecondary)),
          ],
        ],
      ),
    );
    if (!readOnly || onTap == null) return field;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: field,
    );
  }

  Widget _editor() {
    return IgnorePointer(
      ignoring: readOnly && onTap != null,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        readOnly: readOnly,
        enableInteractiveSelection: !readOnly,
        keyboardType: keyboardType,
        maxLines: 1,
        style: AppTextStyles.body(),
        cursorColor: AppColors.brand,
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle: AppTextStyles.body(color: AppColors.textSecondary),
          isCollapsed: true,
          contentPadding: EdgeInsets.zero,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }
}
