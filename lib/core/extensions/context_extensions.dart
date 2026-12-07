import 'package:material_ui/material_ui.dart';

extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  Brightness get brightness => theme.brightness;

  bool get isDarkMode =>
      brightness == Brightness.dark;

  double get screenWidth =>
      MediaQuery.sizeOf(this).width;

  double get screenHeight =>
      MediaQuery.sizeOf(this).height;

  EdgeInsets get screenPadding =>
      MediaQuery.paddingOf(this);

  bool get isTablet => screenWidth >= 600;

  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }
}