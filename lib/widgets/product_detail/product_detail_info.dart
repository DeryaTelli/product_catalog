import 'package:material_ui/material_ui.dart';
import '../../core/extensions/double_extensions.dart';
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

        Text(
          product.title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        _buildPriceSection(context),

        const SizedBox(height: 20),

        _buildStockSection(context),

        const SizedBox(height: 20),

        const Divider(),

        const SizedBox(height: 12),

        Text(
          'Ürün Açıklaması',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          product.description.trim().isEmpty
              ? 'Bu ürün için açıklama bulunmuyor.'
              : product.description,
          style: theme.textTheme.bodyLarge?.copyWith(
            height: 1.6,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildCategory(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        product.category
            .replaceAll('-', ' ')
            .toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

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
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),

        if (product.discountPercentage > 0)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: colorScheme.errorContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${product.discountPercentage.toPercentage} indirim',
              style: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.onErrorContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStockSection(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final bool isInStock = product.stock > 0;

    final Color stockColor;

    if (!isInStock) {
      stockColor = colorScheme.error;
    } else if (product.stock <= 5) {
      stockColor = colorScheme.tertiary;
    } else {
      stockColor = theme.brightness == Brightness.dark
          ? Colors.greenAccent.shade200
          : Colors.green.shade800;
    }

    final String stockText;

    if (!isInStock) {
      stockText = 'Stokta yok';
    } else if (product.stock <= 5) {
      stockText = 'Son ${product.stock} ürün';
    } else {
      stockText = 'Stokta ${product.stock} adet';
    }

    return Row(
      children: [
        Icon(
          isInStock
              ? Icons.inventory_2_outlined
              : Icons.remove_shopping_cart_outlined,
          color: stockColor,
          size: 22,
        ),

        const SizedBox(width: 8),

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
    );
  }
}