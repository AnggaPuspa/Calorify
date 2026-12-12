import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';

class AppAddSessionButton extends StatelessWidget {
  const AppAddSessionButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSize.hit48,
      height: AppSize.hit48,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          child: Center(child: _mark()),
        ),
      ),
    );
  }

  Widget _mark() {
    return Container(
      width: AppSize.addButton,
      height: AppSize.addButton,
      decoration: BoxDecoration(
        color: AppColors.brandTint,
        borderRadius: BorderRadius.circular(AppRadius.r14),
      ),
      child: const Center(
        child: AppIcon(
          AppIconName.plus,
          color: AppColors.brand,
          size: AppSize.icon16,
        ),
      ),
    );
  }
}
