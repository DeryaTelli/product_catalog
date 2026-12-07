import 'package:material_ui/material_ui.dart';
import '../../models/product_model.dart';
import '../../widgets/favorites/favorite_button.dart';
import '../../widgets/product_detail/product_detail_info.dart';
import '../../widgets/product_detail/product_image_slider.dart';

class ProductDetailView extends StatefulWidget {
  final ProductModel product;

  const ProductDetailView({
    super.key,
    required this.product,
  });

  int get productId => product.id;

  @override
  State<ProductDetailView> createState() =>
      _ProductDetailViewState();
}

class _ProductDetailViewState
    extends State<ProductDetailView> {
  // Geçici UI state.
  // Riverpod FavoriteViewModel bağlandığında kaldırılacak.
  bool _isFavorite = false;

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        centerTitle: true,
        actions: [
          FavoriteButton(
            isFavorite: _isFavorite,
            onPressed: _toggleFavorite,
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 650,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.stretch,
                children: [
                  ProductImageSlider(
                    key: ValueKey(product.id),
                    images: product.images,
                    thumbnail: product.thumbnail,
                  ),

                  const SizedBox(height: 24),

                  ProductDetailInfo(
                    product: product,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outlineVariant,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.all(16),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 650,
            ),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton.icon(
                onPressed: _toggleFavorite,
                icon: Icon(
                  _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                ),
                label: Text(
                  _isFavorite
                      ? 'Favorilerden çıkar'
                      : 'Favorilere ekle',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _isFavorite
                      ? colorScheme.errorContainer
                      : colorScheme.primary,
                  foregroundColor: _isFavorite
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