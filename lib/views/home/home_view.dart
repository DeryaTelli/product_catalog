import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/localization/app_strings.dart';

class HomeView extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  static const Color primarySeed = Color(0xFFFE8800);

  const HomeView({
    super.key,
    required this.navigationShell,
  });

  void _onDestinationSelected(
    BuildContext context,
    int index,
  ) {
    context.hideKeyboard();

    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      body: navigationShell,

      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),

          child: Center(
            heightFactor: 1,

            child: Container(
              width: 230,
              height: 64,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 24,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),

              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),

                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 20,
                    sigmaY: 20,
                  ),

                  child: Container(
                    padding: const EdgeInsets.all(5),

                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xB32C2C2E)
                          : const Color(0xB3E5E5EA),

                      borderRadius: BorderRadius.circular(40),

                      border: Border.all(
                        color: isDark
                            ? Colors.white.withAlpha(30)
                            : Colors.white.withAlpha(160),
                        width: 1,
                      ),
                    ),

                    child: Row(
                      children: [
                        _buildNavItem(
                          context,
                          index: 0,
                          icon: Icons.grid_view_outlined,
                          selectedIcon: Icons.grid_view_rounded,
                          label: AppStrings.products,
                        ),

                        _buildNavItem(
                          context,
                          index: 1,
                          icon: Icons.favorite_border_rounded,
                          selectedIcon: Icons.favorite_rounded,
                          label: AppStrings.favorites,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
  }) {
    final isSelected = navigationShell.currentIndex == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Tooltip(
        message: label,

        child: Semantics(
          selected: isSelected,
          button: true,
          label: label,

          child: Material(
            color: Colors.transparent,

            child: InkWell(
              borderRadius: BorderRadius.circular(32),

              onTap: () {
                _onDestinationSelected(context, index);
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,

                height: double.infinity,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),

                  color: isSelected
                      ? isDark
                          ? Colors.white.withAlpha(45)
                          : Colors.white.withAlpha(220)
                      : Colors.transparent,
                ),

                child: Center(
                  child: Icon(
                    isSelected ? selectedIcon : icon,

                    size: 26,

                    color: isSelected
                        ? primarySeed
                        : isDark
                            ? Colors.white
                            : const Color(0xFF3C3C43),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}