import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_catalog/views/products_detail/product_detail.view.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/app_exception.dart';
import '../../models/product_list_state.dart';
import '../../models/product_model.dart';
import '../../viewmodels/category_viewmodel.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_list_viewmodel.dart';
import '../../widgets/common/custom_empty.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/products/category_filter.dart';
import '../../widgets/products/pagination_loading.dart';
import '../../widgets/products/product_card.dart';
import '../../widgets/products/product_search_bar.dart';

class ProductListView extends ConsumerStatefulWidget {
  const ProductListView({super.key});

  @override
  ConsumerState<ProductListView> createState() =>
      _ProductListViewState();
}

class _ProductListViewState
    extends ConsumerState<ProductListView> {
  late final TextEditingController _searchController;

  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController(
      text: ref.read(productSearchQueryProvider),
    );

    _scrollController = ScrollController()
      ..addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.extentAfter >
        AppConstants.paginationThreshold) {
      return;
    }

    final asyncState = ref.read(
      productListViewModelProvider,
    );

    if (asyncState.isLoading ||
        asyncState.hasError) {
      return;
    }

    final currentState = asyncState.asData?.value;

    if (currentState == null ||
        currentState.isLoadingMore ||
        !currentState.hasMore ||
        currentState.loadMoreError != null) {
      return;
    }

    _loadMore();
  }

  Future<void> _loadMore() {
    return ref
        .read(productListViewModelProvider.notifier)
        .loadMore();
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _onSearchChanged(String value) {
    final oldQuery = ref.read(
      productSearchQueryProvider,
    );

    if (oldQuery == value.trim()) return;

    ref
        .read(productListViewModelProvider.notifier)
        .search(value);

    _scrollToTop();
  }

  void _clearSearch() {
    _searchController.clear();

    _onSearchChanged('');
  }

  void _onCategorySelected(String? category) {
    final oldCategory = ref.read(
      selectedCategoryProvider,
    );

    if (oldCategory == category) return;

    FocusScope.of(context).unfocus();

    ref
        .read(productListViewModelProvider.notifier)
        .selectCategory(category);

    _scrollToTop();
  }

  void _clearFilters() {
    _searchController.clear();

    final notifier = ref.read(
      productListViewModelProvider.notifier,
    );

    notifier.search('');
    notifier.selectCategory(null);

    _scrollToTop();
  }

  Future<void> _refreshProducts() {
    return ref
        .read(productListViewModelProvider.notifier)
        .refreshProducts();
  }

  void _openProductDetail(ProductModel product) {
    FocusScope.of(context).unfocus();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return ProductDetailView(
            productId: product.id, product: product,
          );
        },
      ),
    );
  }

  Future<void> _toggleFavorite(
    ProductModel product,
  ) async {
    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Favori işlemi gerçekleştirilemedi.',
            ),
          ),
        );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();

    _scrollController.removeListener(_onScroll);

    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final productsAsync = ref.watch(
      productListViewModelProvider,
    );

    final categoriesAsync = ref.watch(
      categoryViewModelProvider,
    );

    final selectedCategory = ref.watch(
      selectedCategoryProvider,
    );

    final favoritesAsync = ref.watch(
      favoriteViewModelProvider,
    );

    final isUpdatingFavorite = ref.watch(
      favoriteUpdatingProvider,
    );

    final favoriteIds = favoritesAsync.asData?.value
            .map((product) => product.id)
            .toSet() ??
        <int>{};

    final canToggleFavorite =
        favoritesAsync.asData != null &&
        !isUpdatingFavorite;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ürünler',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),

      body: SafeArea(
        bottom: false,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                16, 8, 16, 0,
              ),
              child: Text(
                'Beğendiğin ürünleri keşfet.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: ProductSearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
                onClear: _clearSearch,
              ),
            ),

            const SizedBox(height: 8),

            categoriesAsync.when(
              loading: () {
                return const SizedBox(
                  height: 56,
                  child: Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                );
              },

              error: (error, stackTrace) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Kategoriler yüklenemedi.',
                        ),
                      ),

                      if (selectedCategory != null)
                        TextButton(
                          onPressed: () {
                            _onCategorySelected(null);
                          },
                          child: const Text(
                            'Filtreyi kaldır',
                          ),
                        ),

                      IconButton(
                        tooltip:
                            'Kategorileri tekrar yükle',
                        onPressed: () {
                          ref.invalidate(
                            categoryViewModelProvider,
                          );
                        },
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                );
              },

              data: (categories) {
                return CategoryFilter(
                  categories: categories,
                  selectedCategory: selectedCategory,
                  onCategorySelected:
                      _onCategorySelected,
                );
              },
            ),

            const SizedBox(height: 8),

            Expanded(
              child: productsAsync.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: false,

                loading: () {
                  return const CustomLoading(
                    message: 'Ürünler yükleniyor...',
                  );
                },

                error: (error, stackTrace) {
                  return CustomError(
                    message: AppException.messageOf(
                      error,
                    ),
                    onRetry: _refreshProducts,
                  );
                },

                data: (productState) {
                  if (productState.products.isEmpty) {
                    return _buildEmptyView();
                  }

                  return _buildProductContent(
                    productState,
                    favoriteIds,
                    canToggleFavorite,
                    productsAsync.isLoading,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyView() {
    return RefreshIndicator(
      onRefresh: _refreshProducts,

      child: CustomScrollView(
        physics:
            const AlwaysScrollableScrollPhysics(),

        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,

            child: CustomEmpty(
              icon: Icons.search_off_rounded,
              title: 'Ürün bulunamadı',
              message:
                  'Farklı bir arama veya kategori '
                  'seçmeyi deneyin.',
              buttonText: 'Filtreleri temizle',
              onPressed: _clearFilters,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductContent(
    ProductListState productState,
    Set<int> favoriteIds,
    bool canToggleFavorite,
    bool isRefreshing,
  ) {
    final theme = Theme.of(context);

    final products = productState.products;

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

        return RefreshIndicator(
          onRefresh: _refreshProducts,

          child: CustomScrollView(
            controller: _scrollController,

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

                    childCount: products.length,
                  ),
                ),
              ),

              if (!isRefreshing)
                SliverToBoxAdapter(
                  child: PaginationLoading(
                    isLoading:
                        productState.isLoadingMore,

                    hasMore: productState.hasMore,

                    errorMessage:
                        productState.loadMoreError,

                    onRetry: _loadMore,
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
}