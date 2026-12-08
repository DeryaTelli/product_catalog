import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/navigation/app_bottom_navigation_bar.dart';
import 'home_actions.dart';

class HomeView extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeView({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: navigationShell,

      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: navigationShell.currentIndex,

        onDestinationSelected: (index) =>
            HomeActions.onDestinationSelected(
          context,
          navigationShell,
          index,
        ),
      ),
    );
  }
}