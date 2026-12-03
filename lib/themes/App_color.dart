import 'package:flutter/painting.dart';

class AppColor {
  AppColor._();
  static const Color bg1 = Color(0XFFB8D9EE);
  static const Color bg2 = Color(0XFF6899E3);
  static const Color bg3 = Color(0XFF1D5ACE);
  static const Color bg4 = Color(0XFF052D88);
  static const Color bg5 = Color(0XFF01100D);
  static const Color bg6 = Color(0XFF000413);

  /// Base scaffold colour - matches the gradient's dark end.
  static const Color bgNavy = bg6;

  // Surfaces.
  static const Color pill = Color(0xFF161E2E); // social buttons
  static const Color inputFill = Color(0xFF141B2B); // text fields

  // Borders.
  static const Color border = Color(0xFF2A3346);
  static const Color inputBorder = Color(0xFF232C3E);

  // Text.
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF9AA3B2);

  // Primary button gradient (light cyan -> blue).
  static const Color primaryStart = Color(0xFF7FD4F2);
  static const Color primaryEnd = Color(0xFF2563EB);
  static const RadialGradient backgroundGradient = RadialGradient(
    center: Alignment(0.85, -1.0),
    radius: 1.7,
    colors: [bg1, bg2, bg3, bg4, bg5, bg6],
  );
  static const RadialGradient bottomLeftGlow = RadialGradient(
    center: Alignment(-1.0, 1.1),
    radius: 1.1,
    colors: [bg4, Color(0X00052D88)],
  );
  static const LinearGradient PrimaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryStart, primaryEnd],
  );
}
