import 'package:material_ui/material_ui.dart';

import '../../icons/app_icon.dart';
import '../../tokens/app_size.dart';
import '../../typography/app_h1.dart';
import '../../typography/app_text_styles.dart';
import '../nav_icon_action/app_nav_icon_action.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar.root({
    super.key,
    required this.title,
    this.trailing,
    this.trailingAction,
  }) : detail = false,
       onBack = null;

  const AppTopBar.detail({
    super.key,
    required this.title,
    required this.onBack,
    this.trailing,
    this.trailingAction,
  }) : detail = true;

  final String title;
  final String? trailing;
  final Widget? trailingAction;
  final bool detail;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.hit48,
      child: Row(
        children: [
          if (detail)
            AppNavIconAction(
              icon: AppIconName.chevronLeft,
              onPressed: onBack,
            ),
          Expanded(child: AppH1(title)),
          if (trailingAction != null)
            trailingAction!
          else if (trailing != null)
            Text(trailing!, style: AppTextStyles.subhead()),
        ],
      ),
    );
  }
}
