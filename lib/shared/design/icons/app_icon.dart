import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_size.dart';

enum AppIconName {
  scaleMassFill('scale_mass_fill'),
  personCircleFill('person_circle_fill'),
  chevronLeft('chevron_left'),
  search('search'),
  plus('plus'),
  checkmark('checkmark'),
  info('info'),
  undo('undo'),
  target('target'),
  forkKnife('fork_knife'),
  flame('flame'),
  bolt('bolt'),
  clock('clock'),
  arrowDownRight('arrow_down_right'),
  arrowUpRight('arrow_up_right'),
  chevronRight('chevron_right'),
  homeOutline('home_outline'),
  scaleMassOutline('scale_mass_outline'),
  personOutline('person_outline'),
  homeFill('home_fill'),
  figureWalk('figure_walk');

  const AppIconName(this.fileName);

  final String fileName;
}

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.name, {
    super.key,
    this.color = AppColors.textPrimary,
    this.size = AppSize.icon24,
  });

  final AppIconName name;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/${name.fileName}.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
