import 'package:material_ui/material_ui.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/localization/app_strings.dart';
import '../../models/product_model.dart';
import 'favorite_product_card.dart';

class FavoriteProductList extends StatelessWidget {
  const FavoriteProductList({
    super.key,
    required this.products,
    required this.onProductTap,
    required this.onRemove,
  });

  final List<ProductModel> products;
  final ValueChanged<ProductModel> onProductTap;
  final ValueChanged<ProductModel>? onRemove;

  @override
  Widget build(BuildContext context) {
    final remove = onRemove;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            16, 8, 16, 16,
          ),
          child: Text(
            AppStrings.favoriteCount(products.length),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              16, 0, 16, 16,
            ),
            itemCount: products.length,
            separatorBuilder: (_, _) {
              return const SizedBox(height: 12);
            },
            itemBuilder: (context, index) {
              final product = products[index];

              return FavoriteProductCard(
                key: ValueKey(product.id),
                product: product,
                onTap: () => onProductTap(product),
                onRemove: remove == null
                    ? null
                    : () => remove(product),
              );
            },
          ),
        ),
      ],
    );
  }
}