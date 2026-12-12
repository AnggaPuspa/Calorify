import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';

class AppMonthlyBarChart extends StatelessWidget {
  const AppMonthlyBarChart({super.key, required this.values});

  final List<double> values;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.chart,
      width: double.infinity,
      child: CustomPaint(
        painter: _MonthlyBarPainter(values),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _MonthlyBarPainter extends CustomPainter {
  const _MonthlyBarPainter(this.values);

  final List<double> values;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final high = values.reduce((a, b) => a > b ? a : b);
    for (var index = 0; index < values.length; index++) {
      _bar(canvas, size, index, high);
    }
  }

  void _bar(Canvas canvas, Size size, int index, double high) {
    final slot = size.width / values.length;
    final barWidth = slot - AppSpacing.s8;
    final left = slot * index + AppSpacing.s4;
    final ratio = high == 0 ? 0.0 : values[index] / high;
    final top = size.height - (size.height * ratio);
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, barWidth, size.height - top),
      const Radius.circular(AppRadius.r4),
    );
    canvas.drawRRect(rect, Paint()..color = AppColors.weight);
  }

  @override
  bool shouldRepaint(covariant _MonthlyBarPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
