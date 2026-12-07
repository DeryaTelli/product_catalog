import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/app_exception.dart';
import '../models/product_model.dart';
import '../models/product_response_model.dart';
import '../services/product_service.dart';

final productRepositoryProvider =
    Provider<ProductRepository>((ref) {
  final service = ref.watch(
    productServiceProvider,
  );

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
    int limit = 0,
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