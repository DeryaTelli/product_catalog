import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/app_routers.dart';
import '../../models/product_model.dart';

import '../common/favorite_feedback_actions.dart';

class FavoriteActions {
  FavoriteActions._();

  // Open Product Detail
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

  // Back To Products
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
  ) {
    return FavoriteFeedbackActions.removeFavorite(
      context,
      ref,
      product.id,
    );
  }
}