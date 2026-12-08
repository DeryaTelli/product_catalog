import 'package:material_ui/material_ui.dart';

import '../../core/extensions/double_extensions.dart';
import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../models/product_model.dart';

class ProductDetailInfo extends StatelessWidget {
  final ProductModel product;

  const ProductDetailInfo({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        _buildCategory(context),

        const SizedBox(height: 12),

        // Product Title
        Text(
          product.title,

          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: 24,
            height: 1.3,
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurface,
          ),
        ),

        const SizedBox(height: 16),

        _buildPriceSection(context),

        const SizedBox(height: 20),

        _buildStockSection(context),

        const SizedBox(height: 24),

        Divider(
          color: colorScheme.outlineVariant
              .withValues(alpha: 0.5),
          height: 1,
        ),

        const SizedBox(height: 24),

        _buildDescription(context),
      ],
    );
  }


  Widget _buildCategory(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),

      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkProductImage
            : AppColors.lightProductImage,

        borderRadius: BorderRadius.circular(24),
      ),

      child: Text(
        product.category
            .replaceAll('-', ' ')
            .toUpperCase(),

        style: theme.textTheme.labelSmall?.copyWith(
          fontSize: 11,
          letterSpacing: 0.8,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  // Price
  Widget _buildPriceSection(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,

      children: [
        Text(
          product.price.toPrice,

          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: colorScheme.primary,
          ),
        ),

        if (product.discountPercentage > 0)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),

            decoration: BoxDecoration(
              color: colorScheme.error.withValues(
                alpha: 0.08,
              ),

              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              AppStrings.productDiscount(
                product.discountPercentage.toPercentage,
              ),

              style: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }

  // Stock
  Widget _buildStockSection(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final isInStock = product.stock > 0;
    final isLowStock = product.stock <= 5;

    final Color stockColor;
    final String stockText;
    final IconData stockIcon;

    if (!isInStock) {
      stockColor = colorScheme.error;
      stockText = AppStrings.outOfStock;
      stockIcon = Icons.remove_shopping_cart_outlined;
    } else if (isLowStock) {
      stockColor = AppColors.warning(theme.brightness);

      stockText = AppStrings.remainingStock(
        product.stock,
      );

      stockIcon = Icons.inventory_2_outlined;
    } else {
      stockColor = AppColors.success(theme.brightness);

      stockText = AppStrings.availableStock(
        product.stock,
      );

      stockIcon = Icons.inventory_2_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color: stockColor.withValues(alpha: 0.07),

        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: stockColor.withValues(alpha: 0.15),
        ),
      ),

      child: Row(
        children: [
          Icon(
            stockIcon,
            color: stockColor,
            size: 20,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              stockText,

              style: theme.textTheme.bodyMedium?.copyWith(
                color: stockColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Description
  Widget _buildDescription(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          AppStrings.productDescription,

          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          product.description.trim().isEmpty
              ? AppStrings.noProductDescription
              : product.description,

          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: 15,
            height: 1.7,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}