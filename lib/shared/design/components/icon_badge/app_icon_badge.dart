import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';

enum AppBadgeTone { energy, food, weight, neutral, summary }

class AppIconBadge extends StatelessWidget {
  const AppIconBadge({
    super.key,
    required this.tone,
    required this.icon,
    this.size = AppSize.badge,
    this.iconSize = AppSize.icon18,
  });

  final AppBadgeTone tone;
  final AppIconName icon;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _fill(),
        borderRadius: BorderRadius.circular(size / 2),
      ),
      child: Center(
        child: AppIcon(icon, color: _glyph(), size: iconSize),
      ),
    );
  }

  Color _fill() {
    if (tone == AppBadgeTone.energy) return AppColors.energy;
    if (tone == AppBadgeTone.food) return AppColors.food;
    if (tone == AppBadgeTone.weight) return AppColors.weight;
    if (tone == AppBadgeTone.summary) return AppColors.summary;
    return AppColors.fillSubtle;
  }

  Color _glyph() {
    if (tone == AppBadgeTone.neutral) return AppColors.textSecondary;
    return AppColors.onBrand;
  }
}
