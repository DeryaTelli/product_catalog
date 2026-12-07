import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/product_model.dart';
import '../repositories/favorite_repository.dart';

final favoriteViewModelProvider =
    AsyncNotifierProvider<
        FavoriteViewModel,
        List<ProductModel>>(
  FavoriteViewModel.new,
);

final isFavoriteProvider =
    Provider.family<bool, int>((ref, productId) {
  final favorites = ref.watch(
    favoriteViewModelProvider,
  );

  return favorites.asData?.value.any(
        (product) => product.id == productId,
      ) ??
      false;
});

class FavoriteViewModel
    extends AsyncNotifier<List<ProductModel>> {
  bool _isUpdating = false;

  @override
  Future<List<ProductModel>> build() async {
    final repository = ref.watch(
      favoriteRepositoryProvider,
    );

    final products = await repository.getFavorites();

    return List.unmodifiable(products);
  }

  Future<void> toggleFavorite(
    ProductModel product,
  ) async {
    if (_isUpdating || state.isLoading) return;

    final currentFavorites = state.asData?.value;

    if (currentFavorites == null) return;

    _isUpdating = true;

    final repository = ref.read(
      favoriteRepositoryProvider,
    );

    final updatedFavorites =
        List<ProductModel>.of(currentFavorites);

    final alreadyExists = updatedFavorites.any(
      (item) => item.id == product.id,
    );

    if (alreadyExists) {
      updatedFavorites.removeWhere(
        (item) => item.id == product.id,
      );
    } else {
      updatedFavorites.add(product);
    }

    state = const AsyncLoading<List<ProductModel>>()
        .copyWithPrevious(state);

    try {
      await repository.saveFavorites(
        updatedFavorites,
      );

      if (!ref.mounted) return;

      state = AsyncData(
        List.unmodifiable(updatedFavorites),
      );
    } catch (error) {
      if (ref.mounted) {
        state = AsyncData(currentFavorites);
      }

      rethrow;
    } finally {
      _isUpdating = false;
    }
  }
}