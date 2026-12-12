import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';

class AppGroupedCard extends StatelessWidget {
  const AppGroupedCard({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.all(AppSpacing.s24),
    this.divided = true,
    this.gap = 0,
  });

  final List<Widget> children;
  final EdgeInsetsGeometry padding;
  final bool divided;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _withDividers(),
      ),
    );
  }

  List<Widget> _withDividers() {
    final laid = <Widget>[];
    for (var index = 0; index < children.length; index++) {
      laid.add(children[index]);
      if (index == children.length - 1) continue;
      laid.add(_between());
    }
    return laid;
  }

  Widget _between() {
    if (!divided) return SizedBox(height: gap);
    return const Divider(
      height: AppSpacing.s16,
      thickness: AppSize.hairline,
      color: AppColors.hairline,
    );
  }
}
