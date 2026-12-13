import 'package:calorify/shared/design/design.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('satuan berada di kanan angka dan di dalam bidang', (
    tester,
  ) async {
    final controller = TextEditingController(text: '20');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 350,
              child: AppInputField(
                controller: controller,
                label: 'Umur',
                suffix: 'tahun',
              ),
            ),
          ),
        ),
      ),
    );

    final field = tester.getRect(find.byType(DecoratedBox));
    final value = tester.getRect(find.text('20'));
    final suffix = tester.getRect(find.text('tahun'));

    expect(field.right - suffix.right, AppSpacing.s16 + AppSize.hairline);
    expect(suffix.center.dy, closeTo(field.center.dy, 1));
    expect(suffix.top, greaterThanOrEqualTo(field.top));
    expect(suffix.bottom, lessThanOrEqualTo(field.bottom));
    expect(value.right, lessThan(suffix.left));
  });

  testWidgets('bidang baca-saja merespons tap di seluruh tinggi kontrol', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'Sab, 12 Des');
    addTearDown(controller.dispose);
    var taps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 350,
              child: AppInputField(
                controller: controller,
                label: 'Tanggal',
                readOnly: true,
                onTap: () => taps += 1,
              ),
            ),
          ),
        ),
      ),
    );

    final field = tester.getRect(find.byType(DecoratedBox));
    await tester.tapAt(Offset(field.right - 24, field.center.dy));
    expect(taps, 1);
  });

  testWidgets('ketuk satuan atau tepi pill mengaktifkan input', (tester) async {
    final controller = TextEditingController(text: '20');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 160,
              child: AppInputField(
                controller: controller,
                label: 'Umur',
                suffix: 'tahun',
              ),
            ),
          ),
        ),
      ),
    );

    final box = tester.getRect(find.byType(DecoratedBox));
    await tester.tap(find.text('tahun'));
    await tester.pump();
    expect(_focused(tester), isTrue);

    _focusedNode(tester).unfocus();
    await tester.pump();
    await tester.tapAt(Offset(box.left + 8, box.top + 4));
    await tester.pump();
    expect(_focused(tester), isTrue);
  });
}

bool _focused(WidgetTester tester) => _focusedNode(tester).hasFocus;

FocusNode _focusedNode(WidgetTester tester) {
  return tester.widget<EditableText>(find.byType(EditableText)).focusNode;
}
