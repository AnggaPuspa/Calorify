import 'package:material_ui/material_ui.dart';

import '../../tokens/app_colors.dart';
import '../../tokens/app_size.dart';
import '../../tokens/app_spacing.dart';
import '../../typography/app_text_styles.dart';

class AppWeightLineChart extends StatelessWidget {
  const AppWeightLineChart({
    super.key,
    required this.values,
    this.riseLabels = const [],
    this.startLabel,
    this.endLabel,
  });

  final List<double> values;
  final List<String?> riseLabels;
  final String? startLabel;
  final String? endLabel;

  @override
  Widget build(BuildContext context) {
    _requireMatchingLabels();
    return SizedBox(
      height: AppSize.weightChart,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _WeightLinePainter(
                values: values,
                riseLabels: riseLabels,
                labelStyle: AppTextStyles.caption(),
              ),
            ),
          ),
          if (startLabel != null) _caption(startLabel!, top: true),
          if (endLabel != null) _caption(endLabel!, top: false),
        ],
      ),
    );
  }

  void _requireMatchingLabels() {
    if (riseLabels.isEmpty || riseLabels.length == values.length) return;
    throw FormatException(
      'Label tanggal naik ada ${riseLabels.length} untuk ${values.length} titik. '
      'Diharapkan satu label atau null untuk setiap titik berat.',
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
  const _WeightLinePainter({
    required this.values,
    required this.riseLabels,
    required this.labelStyle,
  });

  final List<double> values;
  final List<String?> riseLabels;
  final TextStyle labelStyle;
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
    _dates(canvas, size, points);
  }

  Rect _plot(Size size) {
    const top = AppSpacing.s48;
    const bottom = AppSpacing.s32;
    return Rect.fromLTWH(0, top, size.width, size.height - top - bottom);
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

  void _dates(Canvas canvas, Size size, List<Offset> points) {
    for (var index = 0; index < points.length; index++) {
      final label = _riseLabel(index);
      if (label == null) continue;
      _date(canvas, size, points[index], label);
    }
  }

  String? _riseLabel(int index) {
    if (index >= riseLabels.length) return null;
    final label = riseLabels[index];
    if (label == null || label.isEmpty) return null;
    return label;
  }

  void _date(Canvas canvas, Size size, Offset point, String label) {
    final painter = TextPainter(
      text: TextSpan(text: label, style: labelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, _dateOrigin(size, point, painter.size));
  }

  Offset _dateOrigin(Size size, Offset point, Size text) {
    final above = point.dy - text.height - AppSpacing.s8;
    final top = above < 0 ? point.dy + AppSpacing.s8 : above;
    return Offset(_dateLeft(size, point, text), top);
  }

  double _dateLeft(Size size, Offset point, Size text) {
    final raw = point.dx - (text.width / 2);
    final maxLeft = size.width - text.width;
    if (raw < 0) return 0;
    if (raw > maxLeft) return maxLeft;
    return raw;
  }

  @override
  bool shouldRepaint(covariant _WeightLinePainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.riseLabels != riseLabels;
  }
}
