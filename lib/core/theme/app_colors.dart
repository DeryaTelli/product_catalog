import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  static const Color primarySeed =
      Color(0xFF6750A4);

  static const Color lightBackground =
      Color(0xFFFFFBFE);

  static const Color darkBackground =
      Color(0xFF141218);

  static const Color lightSuccess =
      Color(0xFF2E7D32);

  static const Color darkSuccess =
      Color(0xFF81C784);

  static const Color lightWarning =
      Color(0xFF9A6700);

  static const Color darkWarning =
      Color(0xFFFFD166);

  static Color success(Brightness brightness) {
    return brightness == Brightness.dark
        ? darkSuccess
        : lightSuccess;
  }

  static Color warning(Brightness brightness) {
    return brightness == Brightness.dark
        ? darkWarning
        : lightWarning;
  }
}