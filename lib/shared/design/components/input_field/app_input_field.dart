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
    this.error,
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
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: AppTextStyles.subhead()),
          const SizedBox(height: AppSpacing.s8),
        ],
        _InputControl(
          controller: controller,
          placeholder: placeholder,
          suffix: suffix,
          leading: leading,
          onChanged: onChanged,
          onTap: onTap,
          keyboardType: keyboardType,
          readOnly: readOnly,
        ),
        if (error != null) ...[
          const SizedBox(height: AppSpacing.s4),
          Text(
            error!,
            style: AppTextStyles.subhead(color: AppColors.summary),
          ),
        ],
      ],
    );
  }
}

class _InputControl extends StatefulWidget {
  const _InputControl({
    required this.controller,
    required this.readOnly,
    this.placeholder,
    this.suffix,
    this.leading,
    this.onChanged,
    this.onTap,
    this.keyboardType,
  });

  final TextEditingController controller;
  final bool readOnly;
  final String? placeholder;
  final String? suffix;
  final AppIconName? leading;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;

  @override
  State<_InputControl> createState() => _InputControlState();
}

class _InputControlState extends State<_InputControl> {
  final FocusNode _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _activate,
      child: Container(
        height: AppSize.control56,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
        decoration: _decoration(),
        child: Row(
          children: [
            if (widget.leading != null) ...[
              AppIcon(
                widget.leading!,
                color: AppColors.textSecondary,
                size: AppSize.icon20,
              ),
              const SizedBox(width: AppSpacing.s8),
            ],
            Expanded(child: _editor()),
            if (widget.suffix != null) ...[
              const SizedBox(width: AppSpacing.s8),
              Text(
                widget.suffix!,
                style: AppTextStyles.body(color: AppColors.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.card),
      border: Border.all(
        color: AppColors.textSecondary,
        width: AppSize.hairline,
      ),
    );
  }

  Widget _editor() {
    return IgnorePointer(
      ignoring: widget.readOnly,
      child: TextField(
        controller: widget.controller,
        focusNode: _focus,
        onChanged: widget.onChanged,
        onTap: widget.onTap,
        readOnly: widget.readOnly,
        enableInteractiveSelection: !widget.readOnly,
        keyboardType: widget.keyboardType,
        maxLines: 1,
        style: AppTextStyles.body(),
        cursorColor: AppColors.brand,
        decoration: InputDecoration(
          hintText: widget.placeholder,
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

  void _activate() {
    if (widget.readOnly) {
      widget.onTap?.call();
      return;
    }
    if (_focus.hasFocus) return;
    _focus.requestFocus();
  }
}
