import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../models/product_model.dart';
import '../services/local_storage_service.dart';

final favoriteRepositoryProvider =
    Provider<FavoriteRepository>((ref) {
  final localStorageService = ref.watch(
    localStorageServiceProvider,
  );

  return FavoriteRepository(localStorageService);
});

class FavoriteRepository {
  final LocalStorageService _localStorageService;

  FavoriteRepository(this._localStorageService);

  Future<List<ProductModel>> getFavorites() async {
    final jsonString = await _localStorageService.getString(
      AppConstants.favoritesStorageKey,
    );

    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    final decodedData = jsonDecode(jsonString) as List;

    return decodedData.map((item) {
      return ProductModel.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }

  Future<void> saveFavorites(
    List<ProductModel> products,
  ) async {
    final jsonList = products.map((product) {
      return product.toJson();
    }).toList();

    final jsonString = jsonEncode(jsonList);

    await _localStorageService.setString(
      AppConstants.favoritesStorageKey,
      jsonString,
    );
  }
}