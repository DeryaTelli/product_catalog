import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/product_model.dart';
import '../common/favorite_feedback_actions.dart';

class ProductDetailActions {
  ProductDetailActions._();

  static Future<void> toggleFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) {
    return FavoriteFeedbackActions.toggleFavorite(context, ref, product);
  }
}
