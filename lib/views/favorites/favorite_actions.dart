import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/routes/app_navigation.dart';
import '../../models/product_model.dart';

import '../common/favorite_feedback_actions.dart';

class FavoriteActions {
  FavoriteActions._();


  static void openProductDetail(
    BuildContext context,
    ProductModel product,
  ) {
    AppNavigation.openProductDetail(
      context,
      product.id,
    );
  }

  
  static void backToProducts(
    BuildContext context,
  ) {
    AppNavigation.backToProducts(context);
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