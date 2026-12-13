import 'package:calorify/features/launch/launch.dart';
import 'package:calorify/features/launch/logic/launch_motion.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('huruf C mulai tersembunyi lalu duduk di tempatnya', () {
    final start = symbolPose(0);
    final settled = symbolPose(1);

    expect(start.opacity, 0);
    expect(start.scale, symbolStartScale);
    expect(start.shift, symbolStartShift);
    expect(settled.opacity, 1);
    expect(settled.scale, 1);
    expect(settled.radians, 0);
    expect(settled.shift, 0);
  });

  test('huruf C membesar melewati ukuran akhir sebelum duduk', () {
    expect(symbolPose(0.14).scale, closeTo(symbolPopScale, 0.02));
    expect(symbolPose(0.3).scale, closeTo(1, 0.02));
  });

  test('alorify masuk dari kiri dan logo mengembang sedikit', () {
    expect(letterPose(0.2, 0).opacity, 0);
    expect(letterPose(0.4, 0).opacity, greaterThan(0.9));
    expect(letterPose(0.4, 6).opacity, lessThan(letterPose(0.4, 0).opacity));
    expect(wordmarkScale(0.545), closeTo(wordmarkPopScale, 0.01));
    expect(wordmarkScale(1), 1);
  });

  testWidgets('intro selesai satu kali lalu membuka aplikasi', (tester) async {
    var finished = 0;
    await tester.pumpWidget(
      MaterialApp(home: LaunchIntro(onFinished: () => finished++)),
    );

    await tester.pumpAndSettle();

    expect(finished, 1);
    expect(tester.takeException(), isNull);
  });
}
