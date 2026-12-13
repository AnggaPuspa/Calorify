const launchDurationMs = 2000;
const symbolWidth = 44.0;
const symbolHeight = 72.0;
const symbolCorner = 26.0;
const wordmarkGap = 3.0;
const symbolStartScale = 0.42;
const symbolPopScale = 1.08;
const symbolStartTurn = 0.383972;
const symbolCounterTurn = -0.069813;
const symbolStartShift = 84.5;
const wordmarkPopScale = 1.024;
const letterRise = 17.0;
const letterBlur = 3.0;
const letterStart = 0.215;
const letterStagger = 66.818 / launchDurationMs;
const letterSpan = 159.091 / launchDurationMs;

class SymbolPose {
  const SymbolPose({
    required this.opacity,
    required this.scale,
    required this.radians,
    required this.shift,
  });

  final double opacity;
  final double scale;
  final double radians;
  final double shift;
}

class LetterPose {
  const LetterPose({
    required this.opacity,
    required this.rise,
    required this.blur,
  });

  final double opacity;
  final double rise;
  final double blur;
}

SymbolPose symbolPose(double t) {
  return SymbolPose(
    opacity: _easeOut(t, 0, 0.11),
    scale: _symbolScale(t),
    radians: _symbolTurn(t),
    shift: _lerp(symbolStartShift, 0, _brand(t, 0.125, 0.35)),
  );
}

LetterPose letterPose(double t, int index) {
  final start = letterStart + (index * letterStagger);
  final progress = _brand(t, start, start + letterSpan);
  return LetterPose(
    opacity: progress,
    rise: _lerp(letterRise, 0, progress),
    blur: _lerp(letterBlur, 0, progress),
  );
}

double wordmarkScale(double t) {
  if (t < 0.46) return 1;
  if (t < 0.545) return _lerp(1, wordmarkPopScale, _easeOut(t, 0.46, 0.545));
  if (t < 0.68) return _lerp(wordmarkPopScale, 1, _brand(t, 0.545, 0.68));
  return 1;
}

double _symbolScale(double t) {
  if (t < 0.14)
    return _lerp(symbolStartScale, symbolPopScale, _brand(t, 0, 0.14));
  return _lerp(symbolPopScale, 1, _brand(t, 0.14, 0.225));
}

double _symbolTurn(double t) {
  if (t < 0.135) {
    return _lerp(symbolStartTurn, symbolCounterTurn, _brand(t, 0, 0.135));
  }
  return _lerp(symbolCounterTurn, 0, _brand(t, 0.135, 0.26));
}

double _brand(double t, double start, double end) {
  return _cubic(t, start, end, 0.22, 1, 0.36, 1);
}

double _easeOut(double t, double start, double end) {
  return _cubic(t, start, end, 0, 0, 0.58, 1);
}

double _cubic(
  double t,
  double start,
  double end,
  double x1,
  double y1,
  double x2,
  double y2,
) {
  final x = _unit(t, start, end);
  if (x <= 0) return 0;
  if (x >= 1) return 1;
  var lo = 0.0;
  var hi = 1.0;
  var guess = x;
  for (var i = 0; i < 16; i++) {
    final at = _bezier(guess, x1, x2);
    if ((at - x).abs() < 0.0005) break;
    if (at < x) {
      lo = guess;
    } else {
      hi = guess;
    }
    guess = (lo + hi) / 2;
  }
  return _bezier(guess, y1, y2);
}

double _bezier(double t, double p1, double p2) {
  final rest = 1 - t;
  return (3 * rest * rest * t * p1) + (3 * rest * t * t * p2) + (t * t * t);
}

double _unit(double t, double start, double end) {
  if (t <= start) return 0;
  if (t >= end) return 1;
  return (t - start) / (end - start);
}

double _lerp(double begin, double end, double t) => begin + ((end - begin) * t);
