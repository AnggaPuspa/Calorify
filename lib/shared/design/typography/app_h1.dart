import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import 'app_text_styles.dart';

class AppH1 extends StatelessWidget {
  const AppH1(this.text, {super.key, this.color = AppColors.textPrimary});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyles.titleL(color: color));
  }
}
