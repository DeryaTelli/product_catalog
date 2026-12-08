import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import 'app_navigation_item.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  static const Color primarySeed = Color(0xFFFE8800);

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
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
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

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
                      Expanded(
                        child: AppNavigationItem(
                          icon: Icons.grid_view_outlined,

                          selectedIcon: Icons.grid_view_rounded,

                          label: AppStrings.products,

                          isSelected: currentIndex == 0,

                          selectedColor: primarySeed,

                          onTap: () => onDestinationSelected(0),
                        ),
                      ),

                      Expanded(
                        child: AppNavigationItem(
                          icon: Icons.favorite_border_rounded,

                          selectedIcon: Icons.favorite_rounded,

                          label: AppStrings.favorites,

                          isSelected: currentIndex == 1,

                          selectedColor: primarySeed,

                          onTap: () => onDestinationSelected(1),
                        ),
                      ),
                    ],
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
