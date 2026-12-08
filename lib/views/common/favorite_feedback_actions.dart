import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/localization/app_strings.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../widgets/common/custom_result_dialog.dart';

class FavoriteFeedbackActions {
  FavoriteFeedbackActions._();

  // Toggle Favorite
  static Future<void> toggleFavorite(
    BuildContext context,
    WidgetRef ref,
    ProductModel product,
  ) async {
    if (ref.read(favoriteUpdatingProvider)) return;

    final wasFavorite = ref.read(
      isFavoriteProvider(product.id),
    );

    await _execute(
      context,

      isRemoval: wasFavorite,

      operation: () => ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product),
    );
  }

  // Remove Favorite
  static Future<void> removeFavorite(
    BuildContext context,
    WidgetRef ref,
    int productId,
  ) async {
    if (ref.read(favoriteUpdatingProvider)) return;

    final isFavorite = ref.read(
      isFavoriteProvider(productId),
    );

    if (!isFavorite) return;

    await _execute(
      context,

      isRemoval: true,

      operation: () => ref
          .read(favoriteViewModelProvider.notifier)
          .removeFavorite(productId),
    );
  }

  // Common Favorite Operation
  static Future<void> _execute(
    BuildContext context, {
    required Future<void> Function() operation,
    required bool isRemoval,
  }) async {
    try {
      await operation();
    } catch (_) {
      if (!context.mounted) return;

      await _showErrorDialog(context);
      return;
    }

    if (!context.mounted) return;

    if (isRemoval) {
      await _showRemovedDialog(context);
    }
  }

  // Favorite Removed Dialog
  static Future<void> _showRemovedDialog(
    BuildContext context,
  ) {
    return CustomResultDialog.show(
      context,

      title: AppStrings.favoriteRemovedTitle,

      description: AppStrings.favoriteRemovedDescription,

      fallbackIcon: Icons.heart_broken_outlined,

      fallbackIconColor:
          Theme.of(context).colorScheme.primary,
    );
  }

  // Favorite Operation Error Dialog
  static Future<void> _showErrorDialog(
    BuildContext context,
  ) {
    return CustomResultDialog.show(
      context,

      title: AppStrings.purchaseFailed,

      description: AppStrings.favoriteOperationError,

      animationAsset: 'assets/animation/error.json',

      repeatAnimation: true,
    );
  }
}