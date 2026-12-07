import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../widgets/favorites/favorite_button.dart';
import '../../widgets/product_detail/product_detail_info.dart';
import '../../widgets/product_detail/product_image_slider.dart';

class ProductDetailView extends ConsumerWidget {
  final ProductModel product;

  const ProductDetailView({super.key, required this.product});

  int get productId => product.id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoriteViewModelProvider);

    final isFavorite = ref.watch(isFavoriteProvider(product.id));

    final canToggleFavorite =
        favoritesAsync.hasValue &&
        !favoritesAsync.isLoading &&
        !favoritesAsync.hasError;

    final VoidCallback? onToggle = canToggleFavorite
        ? () {
            _toggleFavorite(context, ref);
          }
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        centerTitle: true,

        actions: [
          FavoriteButton(isFavorite: isFavorite, onPressed: onToggle),

          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 650),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProductImageSlider(
                    key: ValueKey(product.id),
                    images: product.images,
                    thumbnail: product.thumbnail,
                  ),

                  const SizedBox(height: 24),

                  ProductDetailInfo(product: product),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomBar(context, isFavorite, onToggle),
    );
  }

  Future<void> _toggleFavorite(BuildContext context, WidgetRef ref) async {
    final wasFavorite = ref.read(isFavoriteProvider(product.id));

    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              wasFavorite
                  ? 'Ürün favorilerden çıkarıldı.'
                  : 'Ürün favorilere eklendi.',
            ),
          ),
        );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Favori işlemi gerçekleştirilemedi.')),
        );
    }
  }

  Widget _buildBottomBar(
    BuildContext context,
    bool isFavorite,
    VoidCallback? onToggle,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),

      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.all(16),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: SizedBox(
              width: double.infinity,
              height: 54,

              child: FilledButton.icon(
                onPressed: onToggle,

                icon: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                ),

                label: Text(
                  isFavorite ? 'Favorilerden çıkar' : 'Favorilere ekle',
                ),

                style: FilledButton.styleFrom(
                  backgroundColor: isFavorite
                      ? colorScheme.errorContainer
                      : colorScheme.primary,

                  foregroundColor: isFavorite
                      ? colorScheme.onErrorContainer
                      : colorScheme.onPrimary,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
