import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF68A7F4);
  static const secondary = Color.fromRGBO(39, 39, 58, 1);
  static const dark = Color.fromRGBO(0, 0, 0, 1);
  static const grey = Color.fromRGBO(246, 246, 246, 1);
  static const white = Color.fromRGBO(255, 255, 255, 1);
  static const errorRed = Color.fromRGBO(245, 93, 93, 1);
  static const textGray = Color.fromRGBO(138, 138, 138, 1);
  static const borderColor = Color.fromRGBO(248, 239, 239, 1);
  static const borderColor2 = Color(0xFFECF1FF);
  static const navyBlue = Color.fromRGBO(39, 39, 58, 1);
  static const yellow = Color.fromRGBO(252, 194, 0, 1);

  static const MaterialColor primarySwatch = MaterialColor(
    0xff68A7F4,
    <int, Color>{
      50: primary,
      100: primary,
      200: primary,
      300: primary,
      400: primary,
      500: primary,
      600: primary,
      700: primary,
      800: primary,
      900: primary,
    },
  );
}
