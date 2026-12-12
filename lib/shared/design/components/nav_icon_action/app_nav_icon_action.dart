import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';

class AppNavIconAction extends StatelessWidget {
  const AppNavIconAction({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = AppColors.brandUi,
  });

  final AppIconName icon;
  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.r24),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.r24),
        child: SizedBox(
          width: AppSize.hit48,
          height: AppSize.hit48,
          child: Center(child: AppIcon(icon, color: color, size: AppSize.icon24)),
        ),
      ),
    );
  }
}
