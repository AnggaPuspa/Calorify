import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

enum AppTab { today, weight, profile }

class AppTabBar extends StatelessWidget {
  const AppTabBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final AppTab selected;
  final ValueChanged<AppTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.tabBar,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: Column(
        children: [
          SizedBox(
            height: AppSize.control56,
            child: Row(
              children: [
                _tab(AppTab.today, 'Hari Ini', AppIconName.homeFill, AppIconName.homeOutline),
                _tab(AppTab.weight, 'Berat', AppIconName.scaleMassFill, AppIconName.scaleMassOutline),
                _tab(AppTab.profile, 'Profil', AppIconName.personCircleFill, AppIconName.personOutline),
              ],
            ),
          ),
          const Spacer(),
          Container(
            width: AppSize.homeIndicatorWidth,
            height: AppSize.homeIndicatorHeight,
            decoration: BoxDecoration(
              color: AppColors.textPrimary,
              borderRadius: BorderRadius.circular(
                AppSize.homeIndicatorHeight / 2,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
        ],
      ),
    );
  }

  Widget _tab(AppTab tab, String label, AppIconName active, AppIconName idle) {
    final isActive = tab == selected;
    final color = isActive ? AppColors.brand : AppColors.textSecondary;
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(tab),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(isActive ? active : idle, color: color, size: AppSize.icon24),
            const SizedBox(height: AppSpacing.s2),
            Text(
              label,
              style: isActive
                  ? AppTextStyles.tabLabel(color: color)
                  : AppTextStyles.tabLabelInactive(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
