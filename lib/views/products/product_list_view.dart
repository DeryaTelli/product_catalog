import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:product_catalog/views/products_detail/product_detail.view.dart';

import '../../viewmodels/favorite_viewmodel.dart';
import '../../models/product_model.dart';
import '../../widgets/products/product_card.dart';
import '../../widgets/products/product_search_bar.dart';

class ProductListView extends ConsumerStatefulWidget {
  const ProductListView({super.key});

  @override
  ConsumerState<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends ConsumerState<ProductListView> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  // Geçici UI test verileri.
  // API bağlantısında kaldırılacak.
  final List<ProductModel> _products = const [
    ProductModel(
      id: 1,
      title: 'Essence Mascara Lash Princess',
      description: 'Günlük kullanıma uygun maskara.',
      price: 9.99,
      discountPercentage: 10.48,
      stock: 50,
      category: 'beauty',
      thumbnail: 'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp',
      images: [],
    ),
    ProductModel(
      id: 2,
      title: 'Eyeshadow Palette',
      description: 'Çeşitli renklerden oluşan far paleti.',
      price: 19.99,
      discountPercentage: 5.5,
      stock: 32,
      category: 'beauty',
      thumbnail: 'https://cdn.dummyjson.com/product-images/beauty/eyeshadow-palette-with-mirror/thumbnail.webp',
      images: [],
    ),
    ProductModel(
      id: 3,
      title: 'Powder Canister',
      description: 'Günlük kullanıma uygun pudra.',
      price: 14.99,
      discountPercentage: 8.0,
      stock: 40,
      category: 'beauty',
      thumbnail: 'https://cdn.dummyjson.com/product-images/beauty/powder-canister/thumbnail.webp',
      images: [],
    ),
    ProductModel(
      id: 4,
      title: 'Red Lipstick',
      description: 'Kırmızı renkli ruj.',
      price: 12.99,
      discountPercentage: 6.0,
      stock: 60,
      category: 'beauty',
      thumbnail: 'https://cdn.dummyjson.com/product-images/beauty/red-lipstick/thumbnail.webp',
      images: [],
    ),
  ];

  List<ProductModel> get _filteredProducts {
    final query = _searchQuery.trim().toLowerCase();

    return _products.where((product) {
      return product.title.toLowerCase().contains(query);
    }).toList();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  Future<void> _toggleFavorite(ProductModel product) async {
    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Favori işlemi gerçekleştirilemedi.')),
        );
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  void _openProductDetail(ProductModel product) {
    FocusScope.of(context).unfocus();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return ProductDetailView(product: product);
        },
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final products = _filteredProducts;
    final favoritesAsync = ref.watch(favoriteViewModelProvider);

    final favoriteIds =
        favoritesAsync.value?.map((product) => product.id).toSet() ?? <int>{};

    final canToggleFavorite =
        favoritesAsync.hasValue &&
        !favoritesAsync.isLoading &&
        !favoritesAsync.hasError;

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

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '${products.length} ürün',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: products.isEmpty
                  ? _buildEmptyView(context)
                  : _buildProductGrid(products, favoriteIds, canToggleFavorite),
            ),
          ],
        ),
      ),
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

  Widget _buildEmptyView(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant,
            ),

            const SizedBox(height: 16),

            Text('Ürün bulunamadı', style: theme.textTheme.titleMedium),

            const SizedBox(height: 8),

            Text(
              'Farklı bir kelimeyle tekrar aramayı dene.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 16),

            OutlinedButton(
              onPressed: _clearSearch,
              child: const Text('Aramayı temizle'),
            ),
          ],
        ),
      ),
    );
  }
}
