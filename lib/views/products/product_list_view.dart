import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_catalog/views/products_detail/product_detail.view.dart';
import '../../core/utils/app_exception.dart';
import '../../models/product_model.dart';
import '../../models/product_response_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_list_viewmodel.dart';
import '../../widgets/common/custom_empty.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/products/product_card.dart';
import '../../widgets/products/product_search_bar.dart';


class ProductListView extends ConsumerStatefulWidget {
  const ProductListView({super.key});

  @override
  ConsumerState<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends ConsumerState<ProductListView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController(
      text: ref.read(productSearchQueryProvider),
    );
  }

  void _onSearchChanged(String value) {
    ref.read(productListViewModelProvider.notifier).search(value);
  }

  void _clearSearch() {
    _searchController.clear();

    _onSearchChanged('');
  }

  Future<void> _refreshProducts() {
    return ref.read(productListViewModelProvider.notifier).refreshProducts();
  }

  void _openProductDetail(ProductModel product) {
    FocusScope.of(context).unfocus();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return ProductDetailView(productId: product.id, product: product);
        },
      ),
    );
  }

  Future<void> _toggleFavorite(ProductModel product) async {
    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Favori işlemi gerçekleştirilemedi.')),
        );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final productsAsync = ref.watch(productListViewModelProvider);

    final favoritesAsync = ref.watch(favoriteViewModelProvider);

    final isUpdatingFavorite = ref.watch(favoriteUpdatingProvider);

    final favoriteIds =
        favoritesAsync.asData?.value.map((product) => product.id).toSet() ??
        <int>{};

    final canToggleFavorite =
        favoritesAsync.asData != null && !isUpdatingFavorite;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ürünler',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                'Beğendiğin ürünleri keşfet.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ProductSearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
                onClear: _clearSearch,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: productsAsync.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: false,

                loading: () {
                  return const CustomLoading(message: 'Ürünler yükleniyor...');
                },

                error: (error, stackTrace) {
                  return CustomError(
                    message: AppException.messageOf(error),
                    onRetry: _refreshProducts,
                  );
                },

                data: (response) {
                  return _buildProductContent(
                    response,
                    favoriteIds,
                    canToggleFavorite,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductContent(
    ProductResponseModel response,
    Set<int> favoriteIds,
    bool canToggleFavorite,
  ) {
    final theme = Theme.of(context);
    final products = response.products;

    if (products.isEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) {
          return RefreshIndicator(
            onRefresh: _refreshProducts,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: constraints.maxHeight,
                  child: CustomEmpty(
                    icon: Icons.search_off_rounded,
                    title: 'Ürün bulunamadı',
                    message:
                        'Farklı bir kelimeyle tekrar '
                        'aramayı deneyin.',
                    buttonText: 'Aramayı temizle',
                    onPressed: _clearSearch,
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '${products.length} / ${response.total} ürün',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),

        const SizedBox(height: 12),

        Expanded(
          child: RefreshIndicator(
            onRefresh: _refreshProducts,
            child: _buildProductGrid(products, favoriteIds, canToggleFavorite),
          ),
        ),
      ],
    );
  }

  Widget _buildProductGrid(
    List<ProductModel> products,
    Set<int> favoriteIds,
    bool canToggleFavorite,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final int crossAxisCount;

        if (width < 340) {
          crossAxisCount = 1;
        } else if (width < 600) {
          crossAxisCount = 2;
        } else if (width < 900) {
          crossAxisCount = 3;
        } else {
          crossAxisCount = 4;
        }

        return GridView.builder(
          physics: const AlwaysScrollableScrollPhysics(),

          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),

          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 265,
          ),

          itemCount: products.length,

          itemBuilder: (context, index) {
            final product = products[index];

            return ProductCard(
              key: ValueKey(product.id),

              product: product,

              isFavorite: favoriteIds.contains(product.id),

              onTap: () {
                _openProductDetail(product);
              },

              onFavoriteTap: canToggleFavorite
                  ? () {
                      _toggleFavorite(product);
                    }
                  : null,
            );
          },
        );
      },
    );
  }
}
