import 'package:material_ui/material_ui.dart';

class AppNavigationItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool isSelected;
  final Color selectedColor;
  final VoidCallback onTap;

  const AppNavigationItem({
    super.key,
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.isSelected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Tooltip(
      message: label,

      child: Semantics(
        selected: isSelected,
        button: true,
        label: label,

        child: Material(
          color: Colors.transparent,

          child: InkWell(
            borderRadius: BorderRadius.circular(32),

            onTap: onTap,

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
                      ? selectedColor
                      : isDark
                          ? Colors.white
                          : const Color(0xFF3C3C43),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}