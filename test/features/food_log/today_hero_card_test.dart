import 'package:calorify/features/food_log/view/sections/today_hero_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('tap Riwayat membuka aksi riwayat', (tester) async {
    var opened = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TodayHeroCard(
            remainingText: '507',
            targetText: '2.007',
            eatenText: '1.500',
            onHistory: () => opened = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Riwayat'));
    await tester.pump();

    expect(opened, isTrue);
  });
}
