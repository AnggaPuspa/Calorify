import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppChartBar {
  const AppChartBar({required this.label, required this.value});

  final String label;
  final double value;
}

class AppMonthlyBarChart extends StatelessWidget {
  const AppMonthlyBarChart({
    super.key,
    required this.bars,
    this.target,
    this.color = AppColors.brandFill,
  });

  final List<AppChartBar> bars;
  final double? target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.chart,
      width: double.infinity,
      child: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: _MonthlyBarPainter(bars, target, color),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: AppSpacing.s6),
          _labels(),
        ],
      ),
    );
  }

  Widget _labels() {
    return Row(
      children: [
        for (final bar in bars)
          Expanded(
            child: Text(
              bar.label,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption(),
            ),
          ),
      ],
    );
  }
}

class _MonthlyBarPainter extends CustomPainter {
  const _MonthlyBarPainter(this.bars, this.target, this.color);

  final List<AppChartBar> bars;
  final double? target;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty) return;
    final high = _high();
    for (var index = 0; index < bars.length; index++) {
      _bar(canvas, size, index, high);
    }
    _targetLine(canvas, size, high);
  }

  double _high() {
    var high = 0.0;
    for (final bar in bars) {
      if (bar.value > high) high = bar.value;
    }
    if (target != null && target! > high) high = target!;
    return high;
  }

  void _bar(Canvas canvas, Size size, int index, double high) {
    final slot = size.width / bars.length;
    final left = slot * index + (slot - AppSize.chartBarWidth) / 2;
    final ratio = high == 0 ? 0.0 : bars[index].value / high;
    final top = size.height - (size.height * ratio);
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, AppSize.chartBarWidth, size.height - top),
      const Radius.circular(AppRadius.r4),
    );
    canvas.drawRRect(rect, Paint()..color = color);
  }

  void _targetLine(Canvas canvas, Size size, double high) {
    if (target == null || high == 0) return;
    final y = size.height - (size.height * (target! / high));
    const dash = AppSpacing.s4;
    const gap = AppSpacing.s4;
    var x = 0.0;
    final paint = Paint()
      ..color = color
      ..strokeWidth = AppSize.hairline;
    while (x < size.width) {
      final end = x + dash;
      canvas.drawLine(
        Offset(x, y),
        Offset(end > size.width ? size.width : end, y),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _MonthlyBarPainter oldDelegate) {
    return oldDelegate.bars != bars ||
        oldDelegate.target != target ||
        oldDelegate.color != color;
  }
}
