import 'package:calorify/features/weight_history/logic/weight_draft.dart';
import 'package:calorify/features/weight_history/view/sections/add_weight_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('field berat di sheet bisa diketik tanpa Material di luar', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AddWeightSheet(onSave: _noopSave),
      ),
    );

    await tester.enterText(find.byType(TextField).first, '64,5');
    await tester.pump();

    expect(find.text('64,5'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _noopSave(WeightDraft draft) async {}
