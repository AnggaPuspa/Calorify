import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';

/// Sheet/Subtle Shadow: offset (0, -4), blur 24, hitam 10%.
class AppShadow {
  const AppShadow._();

  static const List<BoxShadow> sheet = [
    BoxShadow(
      color: AppColors.sheetShadow,
      offset: Offset(0, -AppSpacing.s4),
      blurRadius: AppRadius.r24,
    ),
  ];
}
