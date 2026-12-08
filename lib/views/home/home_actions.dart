import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extensions.dart';

class HomeActions {
  HomeActions._();

  // Navigation Destination
  static void onDestinationSelected(
    BuildContext context,
    StatefulNavigationShell navigationShell,
    int index,
  ) {
    context.hideKeyboard();

    navigationShell.goBranch(
      index,

      initialLocation:
          index == navigationShell.currentIndex,
    );
  }
}