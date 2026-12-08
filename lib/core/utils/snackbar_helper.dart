import 'package:material_ui/material_ui.dart';

class SnackBarHelper {
  SnackBarHelper._();

  static void show(
    BuildContext context,
    String message,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }
}