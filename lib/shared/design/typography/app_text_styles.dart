import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../tokens/app_colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  static TextStyle display({Color color = AppColors.textPrimary}) {
    return _style(40, 44, FontWeight.w800, -1, color);
  }

  /// Kunci logo pembuka. Bukan judul layar.
  static TextStyle wordmark({Color color = AppColors.textPrimary}) {
    return _style(57, 72, FontWeight.w800, -4, color);
  }

  static TextStyle titleL({Color color = AppColors.textPrimary}) {
    return _style(28, 34, FontWeight.w700, -0.5, color);
  }

  static TextStyle headline({Color color = AppColors.textPrimary}) {
    return _style(22, 28, FontWeight.w700, -0.5, color);
  }

  static TextStyle titleM({Color color = AppColors.textPrimary}) {
    return _style(17, 24, FontWeight.w600, 0, color);
  }

  static TextStyle body({Color color = AppColors.textPrimary}) {
    return _style(15, 22, FontWeight.w400, 0, color);
  }

  /// Tidak ada di 10 text style Figma. Dipakai judul baris makanan.
  static TextStyle bodySemibold({Color color = AppColors.textPrimary}) {
    return _style(15, 22, FontWeight.w600, 0, color);
  }

  static TextStyle label({Color color = AppColors.textPrimary}) {
    return _style(13, 18, FontWeight.w600, 0, color);
  }

  static TextStyle subhead({Color color = AppColors.textSecondary}) {
    return _style(13, 18, FontWeight.w500, 0, color);
  }

  static TextStyle caption({Color color = AppColors.textSecondary}) {
    return _style(12, 16, FontWeight.w500, 0, color);
  }

  static TextStyle tabLabel({Color color = AppColors.brand}) {
    return _style(11, 14, FontWeight.w600, 0, color);
  }

  static TextStyle tabLabelInactive({Color color = AppColors.textSecondary}) {
    return _style(11, 14, FontWeight.w500, 0, color);
  }

  static TextStyle _style(
    double size,
    double lineHeight,
    FontWeight weight,
    double letterPercent,
    Color color,
  ) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: size * letterPercent / 100,
      color: color,
    );
  }
}
