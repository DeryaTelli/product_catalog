import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/app_strings.dart';
import '../../core/routes/app_routers.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';

class FavoriteActions {
  FavoriteActions._();

  static void openProductDetail(
    BuildContext context,
    ProductModel product,
  ) {
    context.pushNamed(
      AppRoutes.productDetailName,
      pathParameters: {
        AppRoutes.productIdParam: product.id.toString(),
      },
    );
  }

  static void backToProducts(
    BuildContext context,
  ) {
    context.goNamed(
      AppRoutes.productsName,
    );
  }

  static Future<void> removeFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) async {
    String message;

    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .removeFavorite(product.id);

      message = AppStrings.favoriteRemoved;
    } catch (_) {
      message = AppStrings.favoriteOperationError;
    }

    if (!context.mounted) return;

    SnackBarHelper.show(
      context,
      message,
    );
  }
}