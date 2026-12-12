import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppWeightLineChart extends StatelessWidget {
  const AppWeightLineChart({
    super.key,
    required this.values,
    this.startLabel,
    this.endLabel,
  });

  final List<double> values;
  final String? startLabel;
  final String? endLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.chart,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _WeightLinePainter(values)),
          ),
          if (startLabel != null) _caption(startLabel!, top: true),
          if (endLabel != null) _caption(endLabel!, top: false),
        ],
      ),
    );
  }

  Widget _caption(String text, {required bool top}) {
    return Positioned(
      left: top ? 0 : null,
      right: top ? null : 0,
      top: top ? AppSpacing.s2 : null,
      bottom: top ? null : AppSpacing.s4,
      child: Text(text, style: AppTextStyles.subhead()),
    );
  }
}

class _WeightLinePainter extends CustomPainter {
  const _WeightLinePainter(this.values);

  final List<double> values;
  static const double _upperGuide = 0.35;
  static const double _lowerGuide = 0.7;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final plot = _plot(size);
    _guides(canvas, size, plot);
    final points = _points(plot);
    canvas.drawPath(_line(points), _stroke());
    for (final point in points) {
      _dot(canvas, point);
    }
  }

  Rect _plot(Size size) {
    return Rect.fromLTWH(
      0,
      AppSpacing.s24,
      size.width,
      size.height - AppSpacing.s48,
    );
  }

  void _guides(Canvas canvas, Size size, Rect plot) {
    final paint = Paint()
      ..color = AppColors.hairline
      ..strokeWidth = AppSize.hairline;
    for (final fraction in [_upperGuide, _lowerGuide]) {
      final y = plot.top + plot.height * fraction;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  List<Offset> _points(Rect plot) {
    final low = values.reduce((a, b) => a < b ? a : b);
    final high = values.reduce((a, b) => a > b ? a : b);
    final span = high - low;
    return [
      for (var index = 0; index < values.length; index++)
        _point(plot, index, low, span),
    ];
  }

  Offset _point(Rect plot, int index, double low, double span) {
    final x = plot.width * index / (values.length - 1);
    if (span == 0) return Offset(x, plot.center.dy);
    final y = plot.bottom - ((values[index] - low) / span) * plot.height;
    return Offset(x, y);
  }

  Path _line(List<Offset> points) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    return path;
  }

  Paint _stroke() {
    return Paint()
      ..color = AppColors.weight
      ..strokeWidth = AppSpacing.s2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
  }

  void _dot(Canvas canvas, Offset point) {
    canvas.drawCircle(point, AppSpacing.s4, Paint()..color = AppColors.weight);
    canvas.drawCircle(point, AppSpacing.s2, Paint()..color = AppColors.surface);
  }

  @override
  bool shouldRepaint(covariant _WeightLinePainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
