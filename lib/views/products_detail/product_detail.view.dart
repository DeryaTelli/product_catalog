import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/localization/app_strings.dart';
import '../../core/utils/app_exception.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_detail_viewmodel.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/favorites/favorite_button.dart';
import '../../widgets/product_detail/product_detail_info.dart';
import '../../widgets/product_detail/product_image_slider.dart';

class ProductDetailView extends ConsumerWidget {
  final int productId;

  const ProductDetailView({
    super.key,
    required this.productId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final productAsync = ref.watch(
      productDetailViewModelProvider(productId),
    );

    final favoritesAsync = ref.watch(
      favoriteViewModelProvider,
    );

    final isUpdatingFavorite = ref.watch(
      favoriteUpdatingProvider,
    );

    final isFavorite = ref.watch(
      isFavoriteProvider(productId),
    );

    final product = productAsync.asData?.value;

    final canToggleFavorite =
        product != null &&
        favoritesAsync.asData != null &&
        !favoritesAsync.isLoading &&
        !isUpdatingFavorite;

    final VoidCallback? onToggle = canToggleFavorite
        ? () {
            _toggleFavorite(
              context,
              ref,
              product,
            );
          }
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.productDetail,
        ),
        centerTitle: true,
        actions: [
          FavoriteButton(
            isFavorite: isFavorite,
            onPressed: onToggle,
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        bottom: false,
        child: productAsync.when(
          loading: () {
            return const CustomLoading(
              message: AppStrings.productDetailLoading,
            );
          },
          error: (error, stackTrace) {
            return CustomError(
              message: AppException.messageOf(error),
              onRetry: () {
                ref.invalidate(
                  productDetailViewModelProvider(
                    productId,
                  ),
                );
              },
            );
          },
          data: (product) {
            return _buildProductContent(product);
          },
        ),
      ),

      bottomNavigationBar: product == null
          ? null
          : _buildBottomBar(
              context: context,
              isFavorite: isFavorite,
              onToggle: onToggle,
            ),
    );
  }

  // Product content
  Widget _buildProductContent(
    ProductModel product,
  ) {
    return SingleChildScrollView(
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
    );
  }

  // Favorite operation
  Future<void> _toggleFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) async {
    final wasFavorite = ref.read(
      isFavoriteProvider(product.id),
    );

    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);

      if (!context.mounted) return;

      context.showSnackBar(
        wasFavorite
            ? AppStrings.favoriteRemoved
            : AppStrings.favoriteAdded,
      );
    } catch (_) {
      if (!context.mounted) return;

      context.showSnackBar(
        AppStrings.favoriteOperationError,
      );
    }
  }

  // Bottom favorite button
  Widget _buildBottomBar({
    required BuildContext context,
    required bool isFavorite,
    required VoidCallback? onToggle,
  }) {
    final colorScheme = context.colorScheme;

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
                onPressed: onToggle,

                icon: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                ),

                label: Text(
                  isFavorite
                      ? AppStrings.removeFromFavorites
                      : AppStrings.addToFavorites,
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
