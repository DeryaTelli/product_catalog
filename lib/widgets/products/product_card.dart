import 'package:material_ui/material_ui.dart';
import 'package:product_catalog/widgets/favorites/favorite_button.dart';
import '../../core/theme/app_colors.dart';
import '../../models/product_model.dart';
import '../common/custom_network_image.dart';


class ProductCard extends StatelessWidget {
  final ProductModel product;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback? onFavoriteTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      surfaceTintColor: Colors.transparent,

      color: isDark
          ? AppColors.darkCardBackground
          : AppColors.lightCardBackground,

      shadowColor: Colors.black.withValues(
        alpha: isDark ? 0.15 : 0.06,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),

        side: BorderSide(
          color: isDark
              ? AppColors.darkCardBorder
              : AppColors.lightCardBorder,
          width: 0.8,
        ),
      ),

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(8),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Expanded(
                child: _buildProductImage(context),
              ),

              const SizedBox(height: 10),

              _buildProductInfo(context),
            ],
          ),
        ),
      ),
    );
  }

  // Product Image
  Widget _buildProductImage(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Stack(
      fit: StackFit.expand,

      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),

          child: Container(
            color: isDark
                ? AppColors.darkProductImage
                : AppColors.lightProductImage,

            padding: const EdgeInsets.all(6),

            child: CustomNetworkImage(
              imageUrl: product.thumbnail,
              fit: BoxFit.contain,
            ),
          ),
        ),

        Positioned(
          top: 0,
          right: 0,

          child: FavoriteButton(
            isFavorite: isFavorite,
            onPressed: onFavoriteTap,
            iconSize: 18,
            backgroundSize: 32,
            showBackground: true,
          ),
        ),
      ],
    );
  }

  // Product Information
  Widget _buildProductInfo(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Category
          Text(
            product.category
                .replaceAll('-', ' ')
                .toUpperCase(),

            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: theme.textTheme.labelSmall?.copyWith(
              fontSize: 10,
              letterSpacing: 0.6,
              fontWeight: FontWeight.w500,

              color: isDark
                  ? AppColors.darkProductCategory
                  : AppColors.lightProductCategory,
            ),
          ),

          const SizedBox(height: 4),

          // Product Title
          Text(
            product.title,

            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: theme.textTheme.titleSmall?.copyWith(
              fontSize: 14,
              height: 1.3,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 8),

          // Product Price
          Text(
            '\$${product.price.toStringAsFixed(2)}',

            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}