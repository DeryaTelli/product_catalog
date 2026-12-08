import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';
import '../repositories/favorite_repository.dart';

final favoriteUpdatingProvider =
    NotifierProvider<FavoriteUpdatingNotifier, bool>(
  FavoriteUpdatingNotifier.new,
);

class FavoriteUpdatingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setUpdating(bool value) {
    state = value;
  }
}

final favoriteViewModelProvider =
    AsyncNotifierProvider<FavoriteViewModel, List<ProductModel>>(
  FavoriteViewModel.new,
  retry: (retryCount, error) => null,
);

final isFavoriteProvider =
    Provider.autoDispose.family<bool, int>(
  (ref, productId) {
    final favorites = ref.watch(favoriteViewModelProvider);

    return favorites.asData?.value.any(
          (product) => product.id == productId,
        ) ??
        false;
  },
);

class FavoriteViewModel
    extends AsyncNotifier<List<ProductModel>> {

  @override
  Future<List<ProductModel>> build() async {
    final repository = ref.watch(
      favoriteRepositoryProvider,
    );

    final products = await repository.getFavorites();

    return List<ProductModel>.unmodifiable(products);
  }

  // Add or remove favorite
  Future<void> toggleFavorite(ProductModel product) {
    return _updateFavorites((favorites) {
      final alreadyExists = favorites.any(
        (item) => item.id == product.id,
      );

      if (alreadyExists) {
        favorites.removeWhere(
          (item) => item.id == product.id,
        );
      } else {
        favorites.add(product);
      }
    });
  }

  // Remove favorite
  Future<void> removeFavorite(int productId) {
    return _updateFavorites((favorites) {
      favorites.removeWhere(
        (item) => item.id == productId,
      );
    });
  }

  // Common favorite update operation
  Future<void> _updateFavorites(
    void Function(List<ProductModel>) update,
  ) async {
    if (ref.read(favoriteUpdatingProvider)) {
      throw StateError(
        'Favori işlemi zaten devam ediyor.',
      );
    }

    final currentFavorites = state.asData?.value;

    if (currentFavorites == null) {
      throw StateError(
        'Favori listesi henüz hazır değil.',
      );
    }

    final updatingNotifier = ref.read(
      favoriteUpdatingProvider.notifier,
    );

    final repository = ref.read(
      favoriteRepositoryProvider,
    );

    updatingNotifier.setUpdating(true);

    try {
      final updatedFavorites =
          List<ProductModel>.of(currentFavorites);

      update(updatedFavorites);

      await repository.saveFavorites(
        updatedFavorites,
      );

      if (!ref.mounted) return;

      state = AsyncData(
        List<ProductModel>.unmodifiable(
          updatedFavorites,
        ),
      );
    } finally {
      if (ref.mounted) {
        updatingNotifier.setUpdating(false);
      }
    }
  }
}