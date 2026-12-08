import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/app_exception.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_list_viewmodel.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/products/product_category_section.dart';
import '../../widgets/products/product_empty_state.dart';
import '../../widgets/products/product_grid.dart';
import '../../widgets/products/product_list_header.dart';
import 'product_list_actions.dart';

class ProductListView extends ConsumerStatefulWidget {
  const ProductListView({super.key});

  @override
  ConsumerState<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends ConsumerState<ProductListView> {
  late final TextEditingController _searchController;
  late final ScrollController _scrollController;
  late final ProductListActions _actions = ProductListActions(
    ref: ref,
    searchController: _searchController,
    scrollController: _scrollController,
  );

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController(
      text: ref.read(productSearchQueryProvider),
    );

    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() => _actions.onScroll();

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _searchController.dispose();
    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            ProductListHeader(
              controller: _searchController,
              onSearchChanged: _actions.search,
              onClearSearch: _actions.clearSearch,
            ),

            const SizedBox(height: 8),

            ProductCategorySection(
              onCategorySelected: (category) =>
                  _actions.selectCategory(context, category),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: productsAsync.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: false,

                loading: () =>
                    const CustomLoading(message: 'Ürünler yükleniyor...'),

                error: (error, _) => CustomError(
                  message: AppException.messageOf(error),
                  onRetry: _actions.refreshProducts,
                ),

                data: (productState) {
                  if (productState.products.isEmpty) {
                    return ProductEmptyState(
                      onRefresh: _actions.refreshProducts,
                      onClearFilters: _actions.clearFilters,
                    );
                  }

                  return ProductGrid(
                    productState: productState,
                    scrollController: _scrollController,
                    favoriteIds: favoriteIds,
                    isRefreshing: productsAsync.isLoading,

                    onRefresh: _actions.refreshProducts,
                    onLoadMore: _actions.loadMore,

                    onProductTap: (product) =>
                        _actions.openProductDetail(context, product),

                    onFavoriteTap: canToggleFavorite
                        ? (product) => _actions.toggleFavorite(context, product)
                        : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
