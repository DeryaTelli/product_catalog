import 'package:material_ui/material_ui.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback? onPressed;
  final double iconSize;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    this.onPressed,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onPressed,
      tooltip: isFavorite
          ? 'Favorilerden çıkar'
          : 'Favorilere ekle',
      iconSize: iconSize,
      icon: Icon(
        isFavorite
            ? Icons.favorite_rounded
            : Icons.favorite_border_rounded,
        color: onPressed == null
            ? colorScheme.onSurface.withValues(alpha: 0.38)
            : isFavorite
                ? colorScheme.error
                : colorScheme.onSurfaceVariant,
      ),
    );
  }
}