import 'package:calorify/features/profile/profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('profil wanita menampilkan catatan batas minimum', (
    tester,
  ) async {
    await tester.pumpWidget(_page(_femaleRare()));

    expect(find.text('Wanita'), findsOneWidget);
    expect(find.text('1.200'), findsOneWidget);
    expect(
      find.text('Target awal 925 · Batas minimum 1.200 kkal'),
      findsOneWidget,
    );

    final label = tester.getTopLeft(find.text('Jenis kelamin'));
    final value = tester.getTopLeft(find.text('Wanita'));
    expect(label.dy, lessThan(value.dy));
  });

  testWidgets('profil pria tidak menampilkan catatan batas', (tester) async {
    await tester.pumpWidget(_page(_male()));

    expect(find.text('Pria'), findsOneWidget);
    expect(find.text('2.007'), findsOneWidget);
    expect(find.textContaining('Batas minimum'), findsNothing);
  });
}

Widget _page(BodyProfile profile) {
  return MaterialApp(
    home: Scaffold(body: ProfilePage(summary: summarizeProfile(profile))),
  );
}

BodyProfile _male() {
  return BodyProfile(
    sex: Sex.male,
    ageYears: 20,
    heightCm: 170,
    weightKg: 65,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}

BodyProfile _femaleRare() {
  return BodyProfile(
    sex: Sex.female,
    ageYears: 20,
    heightCm: 155,
    weightKg: 48,
    activityLevel: ActivityLevel.rare,
    goal: CalorieGoal.loseWeight,
  );
}
