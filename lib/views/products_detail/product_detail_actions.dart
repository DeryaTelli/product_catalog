import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/localization/app_strings.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';

class ProductDetailActions {
  ProductDetailActions._();

  static Future<void> toggleFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) async {
    final wasFavorite = ref.read(
      isFavoriteProvider(product.id),
    );

    String message;

    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);

      message = wasFavorite
          ? AppStrings.favoriteRemoved
          : AppStrings.favoriteAdded;

    } catch (_) {
      message = AppStrings.favoriteOperationError;
    }

    if (!context.mounted) return;

    context.showSnackBar(message);
  }
}