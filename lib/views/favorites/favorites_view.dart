import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_catalog/widgets/favorites/favrorite_product_list.dart';
import '../../core/localization/app_strings.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../widgets/common/custom_error.dart';
import '../../widgets/common/custom_loading.dart';
import '../../widgets/common/theme_mode_button.dart';
import '../../widgets/favorites/favorite_empty_state.dart';
import 'favorite_actions.dart';

class FavoritesView extends ConsumerWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(
      favoriteViewModelProvider,
    );

    final isUpdating = ref.watch(
      favoriteUpdatingProvider,
    );

    final canRemove =
        !isUpdating && !favoritesAsync.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.favorites),
        actions: const [
          ThemeModeButton(),
          SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        bottom: false,
        child: favoritesAsync.when(
          loading: () => const CustomLoading(
            message: AppStrings.favoritesLoading,
          ),

          error: (_, _) => CustomError(
            message: AppStrings.favoritesLoadError,
            onRetry: () => ref.invalidate(
              favoriteViewModelProvider,
            ),
          ),

          data: (products) {
            if (products.isEmpty) {
              return FavoriteEmptyState(
                onBackToProducts: () =>
                    FavoriteActions.backToProducts(
                  context,
                ),
              );
            }

            return FavoriteProductList(
              products: products,

              onProductTap: (product) =>
                  FavoriteActions.openProductDetail(
                context,
                product,
              ),

              onRemove: canRemove
                  ? (product) =>
                      FavoriteActions.removeFavorite(
                        context,
                        ref,
                        product,
                      )
                  : null,
            );
          },
        ),
      ),
    );
  }
}