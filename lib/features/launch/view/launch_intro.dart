import 'dart:ui';

import 'package:calorify/features/launch/logic/launch_motion.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

const _name = 'alorify';

class LaunchIntro extends StatefulWidget {
  const LaunchIntro({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<LaunchIntro> createState() => _LaunchIntroState();
}

class _LaunchIntroState extends State<LaunchIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: launchDurationMs),
  );
  var _started = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _arm());
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: Center(
        child: AnimatedBuilder(
          animation: _motion,
          builder: (context, _) => _Wordmark(progress: _motion.value),
        ),
      ),
    );
  }

  void _arm() {
    if (!mounted || _started) return;
    if (MediaQuery.sizeOf(context).isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _arm());
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _play());
  }

  void _play() {
    if (!mounted || _started) return;
    _started = true;
    _motion.forward().whenComplete(_finishAfterFrame);
  }

  void _finishAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onFinished();
    });
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final symbol = symbolPose(progress);
    return Semantics(
      label: 'Calorify',
      child: Transform.scale(
        scale: wordmarkScale(progress),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _symbol(symbol),
            const SizedBox(width: wordmarkGap),
            ..._letters(),
          ],
        ),
      ),
    );
  }

  Widget _symbol(SymbolPose pose) {
    return Opacity(
      opacity: pose.opacity,
      child: Transform.translate(
        offset: Offset(pose.shift, 0),
        child: Transform.rotate(
          angle: pose.radians,
          child: Transform.scale(scale: pose.scale, child: _mark()),
        ),
      ),
    );
  }

  Widget _mark() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(symbolCorner),
      child: SizedBox(
        width: symbolWidth,
        height: symbolHeight,
        child: SvgPicture.asset('assets/brand/calorify_monogram.svg'),
      ),
    );
  }

  List<Widget> _letters() {
    return [
      for (var index = 0; index < _name.length; index++)
        _letter(_name[index], letterPose(progress, index)),
    ];
  }

  Widget _letter(String char, LetterPose pose) {
    final glyph = Text(char, style: AppTextStyles.wordmark());
    return Opacity(
      opacity: pose.opacity,
      child: Transform.translate(
        offset: Offset(0, pose.rise),
        child: pose.blur <= 0 ? glyph : _blur(glyph, pose.blur),
      ),
    );
  }

  Widget _blur(Widget glyph, double amount) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: amount, sigmaY: amount),
      child: glyph,
    );
  }
}
