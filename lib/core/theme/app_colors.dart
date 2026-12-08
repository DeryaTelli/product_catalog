import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  // Primary Color
  static const Color primarySeed = Color(0xFFFE8800);

  // Background Colors
  static const Color lightBackground = Color(0xFFFFFBFE);
  static const Color darkBackground = Color(0xFF141218);

  // AppBar Colors
  static const Color lightAppBarBackground = Color(0xFFFFFFFF);
  static const Color darkAppBarBackground = Color(0xFF1E1B22);

  static const Color lightAppBarShadow = Color(0x66000000);
  static const Color darkAppBarShadow = Color(0x80000000);

  // Text Colors
  static const Color lightTextColor = Color(0xFF1B1B1B);
  static const Color darkTextColor = Color(0xFFF5F5F5);

  static const Color lightHintColor = Color(0xFF838383);
  static const Color darkHintColor = Color(0xFFAAAAAA);

  // Success Colors
  static const Color lightSuccess = Color(0xFF22B05A);
  static const Color darkSuccess = Color(0xFF81C784);

  // Warning Colors
  static const Color lightWarning = Color(0xFF9A6700);
  static const Color darkWarning = Color(0xFFFFD166);

  // Primary Gradient
  static const LinearGradient primaryButtonGradient = LinearGradient(
    colors: [Color(0xFFFEC380), Color(0xFFFEA033), Color(0xFFFE8800)],
    stops: [0.0, 0.17, 1.0],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static Color success(Brightness brightness) {
    return brightness == Brightness.dark ? darkSuccess : lightSuccess;
  }

  static Color warning(Brightness brightness) {
    return brightness == Brightness.dark ? darkWarning : lightWarning;
  }

  static Color appBarBackground(Brightness brightness) {
    return brightness == Brightness.dark
        ? darkAppBarBackground
        : lightAppBarBackground;
  }

  static Color appBarShadow(Brightness brightness) {
    return brightness == Brightness.dark ? darkAppBarShadow : lightAppBarShadow;
  }

  static Color textColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkTextColor : lightTextColor;
  }

  static Color hintColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkHintColor : lightHintColor;
  }
}
