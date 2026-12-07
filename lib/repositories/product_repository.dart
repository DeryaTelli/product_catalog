import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/app_exception.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/product_response_model.dart';
import '../services/product_service.dart';

final productRepositoryProvider =
    Provider<ProductRepository>((ref) {
  final service = ref.watch(productServiceProvider);

  return ProductRepository(service);
});

class ProductRepository {
  final ProductService _service;

  ProductRepository(this._service);

  Future<ProductResponseModel> getProducts({
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final json = await _service.getProducts(
      limit: limit,
      skip: skip,
      cancelToken: cancelToken,
    );

    return _parseResponse(json);
  }

  Future<ProductModel> getProductById(
    int id, {
    CancelToken? cancelToken,
  }) async {
    final json = await _service.getProductById(
      id,
      cancelToken: cancelToken,
    );

    try {
      return ProductModel.fromJson(json);
    } on TypeError {
      throw const AppException(
        'Ürün bilgileri okunamadı.',
      );
    } on FormatException {
      throw const AppException(
        'Ürün bilgileri geçersiz.',
      );
    }
  }

  Future<ProductResponseModel> searchProducts({
    required String query,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final json = await _service.searchProducts(
      query: query,
      limit: limit,
      skip: skip,
      cancelToken: cancelToken,
    );

    return _parseResponse(json);
  }

  Future<List<CategoryModel>> getCategories({
    CancelToken? cancelToken,
  }) async {
    final jsonList = await _service.getCategories(
      cancelToken: cancelToken,
    );

    try {
      return List<CategoryModel>.unmodifiable(
        jsonList.map(
          (item) => CategoryModel.fromJson(
            Map<String, dynamic>.from(item as Map),
          ),
        ),
      );
    } on TypeError {
      throw const AppException(
        'Kategori bilgileri okunamadı.',
      );
    } on FormatException {
      throw const AppException(
        'Kategori bilgileri geçersiz.',
      );
    }
  }

  Future<ProductResponseModel> getProductsByCategory({
    required String category,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final json = await _service.getProductsByCategory(
      category: category,
      limit: limit,
      skip: skip,
      cancelToken: cancelToken,
    );

    return _parseResponse(json);
  }

  Future<ProductResponseModel> getCatalogPage({
    String query = '',
    String? category,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty && category == null) {
      return getProducts(
        limit: limit,
        skip: skip,
        cancelToken: cancelToken,
      );
    }

    if (normalizedQuery.isEmpty && category != null) {
      return getProductsByCategory(
        category: category,
        limit: limit,
        skip: skip,
        cancelToken: cancelToken,
      );
    }

    if (category == null) {
      return searchProducts(
        query: normalizedQuery,
        limit: limit,
        skip: skip,
        cancelToken: cancelToken,
      );
    }

    // Arama ve kategori birlikte seçildiğinde
    // bütün eşleşen arama sonuçlarını getir.
    final response = await searchProducts(
      query: normalizedQuery,
      limit: 0,
      skip: 0,
      cancelToken: cancelToken,
    );

    final filteredProducts = response.products
        .where(
          (product) => product.category == category,
        )
        .toList();

    final remainingProducts =
        filteredProducts.skip(skip);

    final pageProducts = limit == 0
        ? remainingProducts.toList()
        : remainingProducts.take(limit).toList();

    return ProductResponseModel(
      products: List<ProductModel>.unmodifiable(
        pageProducts,
      ),
      total: filteredProducts.length,
      skip: skip,
      limit: limit,
    );
  }

  ProductResponseModel _parseResponse(
    Map<String, dynamic> json,
  ) {
    try {
      return ProductResponseModel.fromJson(json);
    } on TypeError {
      throw const AppException(
        'Ürün listesi okunamadı.',
      );
    } on FormatException {
      throw const AppException(
        'Ürün listesi geçersiz.',
      );
    }
  }
}