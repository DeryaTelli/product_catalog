import 'package:material_ui/material_ui.dart';
import '../../models/product_list_state.dart';
import '../../models/product_model.dart';
import 'pagination_loading.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({
    super.key,
    required this.productState,
    required this.scrollController,
    required this.favoriteIds,
    required this.isRefreshing,
    required this.onRefresh,
    required this.onLoadMore,
    required this.onProductTap,
    required this.onFavoriteTap,
  });

  final ProductListState productState;
  final ScrollController scrollController;
  final Set<int> favoriteIds;
  final bool isRefreshing;

  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;

  final ValueChanged<ProductModel> onProductTap;
  final ValueChanged<ProductModel>? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final products = productState.products;
    final favoriteCallback = onFavoriteTap;

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = _getCrossAxisCount(
          constraints.maxWidth,
        );

        return RefreshIndicator(
          onRefresh: onRefresh,

          child: CustomScrollView(
            controller: scrollController,

            physics:
                const AlwaysScrollableScrollPhysics(),

            keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,

            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16, 4, 16, 12,
                  ),
                  child: Text(
                    '${products.length} / '
                    '${productState.total} ürün',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(
                          color: theme
                              .colorScheme.onSurfaceVariant,
                        ),
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),

                sliver: SliverGrid(
                  gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 265,
                  ),

                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final product = products[index];

                      return ProductCard(
                        key: ValueKey(product.id),

                        product: product,

                        isFavorite: favoriteIds.contains(
                          product.id,
                        ),

                        onTap: () => onProductTap(
                          product,
                        ),

                        onFavoriteTap:
                            favoriteCallback == null
                                ? null
                                : () => favoriteCallback(
                                      product,
                                    ),
                      );
                    },
                    childCount: products.length,
                  ),
                ),
              ),

              if (!isRefreshing)
                SliverToBoxAdapter(
                  child: PaginationLoading(
                    isLoading: productState.isLoadingMore,
                    hasMore: productState.hasMore,
                    errorMessage: productState.loadMoreError,
                    onRetry: onLoadMore,
                  ),
                ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 16),
              ),
            ],
          ),
        );
      },
    );
  }

  int _getCrossAxisCount(double width) {
    if (width < 340) return 1;
    if (width < 600) return 2;
    if (width < 900) return 3;

    return 4;
  }
}