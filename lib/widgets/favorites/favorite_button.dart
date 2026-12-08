import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback? onPressed;
  final double iconSize;
  final bool showBackground;
  final double backgroundSize;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    this.onPressed,
    this.iconSize = 24,
    this.showBackground = false,
    this.backgroundSize = 32,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final iconColor = onPressed == null
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : isFavorite
            ? colorScheme.error
            : isDark
                ? AppColors.darkFavoriteIcon
                : AppColors.lightFavoriteIcon;

    final icon = Icon(
      isFavorite
          ? Icons.favorite_rounded
          : Icons.favorite_border_rounded,
      size: iconSize,
      color: iconColor,
    );

    return IconButton(
      onPressed: onPressed,

      tooltip: isFavorite
          ? 'Favorilerden çıkar'
          : 'Favorilere ekle',

      iconSize: iconSize,

      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(48, 48),
        fixedSize: const Size(48, 48),
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),

      icon: showBackground
          ? AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,

              width: backgroundSize,
              height: backgroundSize,

              alignment: Alignment.center,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: isDark
                    ? AppColors.darkFavoriteBackground
                    : AppColors.lightFavoriteBackground,

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.05,
                    ),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: icon,
            )
          : icon,
    );
  }
}