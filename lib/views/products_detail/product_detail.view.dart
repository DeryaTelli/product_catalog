import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_strings.dart';
import '../../core/utils/app_exception.dart';

import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_detail_viewmodel.dart';

import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';

import '../../widgets/favorites/favorite_button.dart';

import '../../widgets/product_detail/product_detail_content.dart';
import '../../widgets/product_detail/product_detail_bottom_bar.dart';
import '../../widgets/product_detail/purchase_result_dialog.dart';

import 'product_detail_actions.dart';

class ProductDetailView extends ConsumerWidget {
  final int productId;

  const ProductDetailView({
    super.key,
    required this.productId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
        favoritesAsync.asData != null &&
        !favoritesAsync.isLoading &&
        !isUpdatingFavorite;

    final VoidCallback? onToggle =
        product != null && canToggleFavorite
            ? () => ProductDetailActions.toggleFavorite(
                  context,
                  ref,
                  product,
                )
            : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.productDetail,
        ),

        actions: [
          FavoriteButton(
            isFavorite: isFavorite,
            onPressed: onToggle,
            iconSize: 22,
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        bottom: false,

        child: productAsync.when(
          loading: () => const CustomLoading(
            message: AppStrings.productDetailLoading,
          ),

          error: (error, _) => CustomError(
            message: AppException.messageOf(error),

            onRetry: () => ref.invalidate(
              productDetailViewModelProvider(productId),
            ),
          ),

          data: (product) => ProductDetailContent(
            product: product,
          ),
        ),
      ),

      bottomNavigationBar: product == null
          ? null
          : ProductDetailBottomBar(
              onPurchase: () {
                PurchaseResultDialog.show(context);
              },
            ),
    );
  }
}