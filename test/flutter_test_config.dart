import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

Future<void> testExecutable(Future<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w400);
  GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w500);
  GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600);
  GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700);
  GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800);
  await GoogleFonts.pendingFonts();
  await testMain();
}
