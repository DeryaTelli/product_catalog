import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_catalog/views/products_detail/product_detail.view.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../widgets/common/custom_empty.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/favorites/favorite_product_card.dart';

class FavoritesView extends ConsumerWidget {
  const FavoritesView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final favoritesAsync = ref.watch(
      favoriteViewModelProvider,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favoriler',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        bottom: false,
        child: favoritesAsync.when(
          loading: () {
            return const CustomLoading(
              message: 'Favoriler yükleniyor...',
            );
          },

          error: (error, stackTrace) {
            return CustomError(
              message:
                  'Favoriler yüklenemedi. Lütfen tekrar deneyin.',
              onRetry: () {
                ref.invalidate(
                  favoriteViewModelProvider,
                );
              },
            );
          },

          data: (products) {
            if (products.isEmpty) {
              return const CustomEmpty(
                icon: Icons.favorite_border_rounded,
                title: 'Henüz favori ürün yok',
                message:
                    'Beğendiğin ürünleri kalp ikonuna '
                    'dokunarak favorilerine ekleyebilirsin.',
              );
            }

            return _buildFavoriteList(
              context,
              ref,
              products,
              favoritesAsync.isLoading,
            );
          },
        ),
      ),
    );
  }

  Widget _buildFavoriteList(
    BuildContext context,
    WidgetRef ref,
    List<ProductModel> products,
    bool isUpdating,
  ) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            16, 8, 16, 16,
          ),
          child: Text(
            '${products.length} kayıtlı ürün',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),

        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              16, 0, 16, 16,
            ),

            itemCount: products.length,

            separatorBuilder: (context, index) {
              return const SizedBox(height: 12);
            },

            itemBuilder: (context, index) {
              final product = products[index];

              return FavoriteProductCard(
                key: ValueKey(product.id),
                product: product,

                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) {
                        return ProductDetailView(
                          product: product,
                        );
                      },
                    ),
                  );
                },

                onRemove: isUpdating
                    ? null
                    : () {
                        _removeFavorite(
                          context,
                          ref,
                          product,
                        );
                      },
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _removeFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) async {
    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Ürün favorilerden çıkarıldı.'),
          ),
        );
    } catch (error) {
      if (!context.mounted) return;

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
}