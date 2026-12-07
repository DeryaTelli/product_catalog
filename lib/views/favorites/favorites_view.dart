import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/localization/app_strings.dart';
import '../../core/routes/app_routers.dart';

import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../widgets/common/custom_empty.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/common/theme_mode_button.dart';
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

    final isUpdatingFavorite = ref.watch(
      favoriteUpdatingProvider,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.favorites,
        ),
        actions: const [
          ThemeModeButton(),
          SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        bottom: false,
        child: favoritesAsync.when(
          loading: () {
            return const CustomLoading(
              message: AppStrings.favoritesLoading,
            );
          },

          error: (error, stackTrace) {
            return CustomError(
              message: AppStrings.favoritesLoadError,
              onRetry: () {
                ref.invalidate(
                  favoriteViewModelProvider,
                );
              },
            );
          },

          data: (products) {
            if (products.isEmpty) {
              return _buildEmptyView(context);
            }

            return _buildFavoriteList(
              context: context,
              ref: ref,
              products: products,
              isUpdating:
                  isUpdatingFavorite ||
                  favoritesAsync.isLoading,
            );
          },
        ),
      ),
    );
  }

  // Empty state
  Widget _buildEmptyView(
    BuildContext context,
  ) {
    return CustomEmpty(
      icon: Icons.favorite_border_rounded,

      title: AppStrings.emptyFavoritesTitle,

      message: AppStrings.emptyFavoritesMessage,

      buttonText: AppStrings.backToProducts,

      onPressed: () {
        context.goNamed(
          AppRoutes.productsName,
        );
      },
    );
  }

  // Favorites list
  Widget _buildFavoriteList({
    required BuildContext context,
    required WidgetRef ref,
    required List<ProductModel> products,
    required bool isUpdating,
  }) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            16, 8, 16, 16,
          ),
          child: Text(
            AppStrings.favoriteCount(
              products.length,
            ),
            style: context.textTheme.bodyMedium
                ?.copyWith(
                  color:
                      context.colorScheme.onSurfaceVariant,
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
                  _openProductDetail(
                    context,
                    product,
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

  // Navigation
  void _openProductDetail(
    BuildContext context,
    ProductModel product,
  ) {
    context.pushNamed(
      AppRoutes.productDetailName,
      pathParameters: {
        AppRoutes.productIdParam:
            product.id.toString(),
      },
    );
  }

  // Remove favorite
  Future<void> _removeFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) async {
    final messenger = ScaffoldMessenger.of(
      context,
    );

    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);

      if (!messenger.mounted) return;

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              AppStrings.favoriteRemoved,
            ),
          ),
        );
    } catch (_) {
      if (!messenger.mounted) return;

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              AppStrings.favoriteOperationError,
            ),
          ),
        );
    }
  }
}
