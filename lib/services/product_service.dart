import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/app_exception.dart';
import 'dio_service.dart';

final productServiceProvider =
    Provider<ProductService>((ref) {
  final dio = ref.watch(dioProvider);

  return ProductService(dio);
});

class ProductService {
  final Dio _dio;

  ProductService(this._dio);

  Future<Map<String, dynamic>> getProducts({
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) {
    return _getJson(
      ApiConstants.products,
      queryParameters: {
        'limit': limit,
        'skip': skip,
      },
      cancelToken: cancelToken,
    );
  }

  Future<Map<String, dynamic>> getProductById(
    int id, {
    CancelToken? cancelToken,
  }) {
    return _getJson(
      ApiConstants.productDetail(id),
      cancelToken: cancelToken,
    );
  }

  Future<Map<String, dynamic>> searchProducts({
    required String query,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) {
    return _getJson(
      ApiConstants.searchProducts,
      queryParameters: {
        'q': query,
        'limit': limit,
        'skip': skip,
      },
      cancelToken: cancelToken,
    );
  }

  Future<Map<String, dynamic>> getProductsByCategory({
    required String category,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) {
    return _getJson(
      ApiConstants.productsByCategory(category),
      queryParameters: {
        'limit': limit,
        'skip': skip,
      },
      cancelToken: cancelToken,
    );
  }

  Future<List<dynamic>> getCategories({
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        ApiConstants.categories,
        cancelToken: cancelToken,
      );

      final data = response.data;

      if (data == null) {
        throw const AppException(
          'Kategori bilgileri alınamadı.',
        );
      }

      return data;
    } on DioException catch (error) {
      throw AppException.fromDioException(error);
    } on TypeError {
      throw const AppException(
        'Kategori verileri geçersiz.',
      );
    } on FormatException {
      throw const AppException(
        'Kategori verileri okunamadı.',
      );
    }
  }

  Future<Map<String, dynamic>> _getJson(
    String path, {
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      );

      final data = response.data;

      if (data == null) {
        throw const AppException(
          'Sunucudan boş veri alındı.',
        );
      }

      return data;
    } on DioException catch (error) {
      throw AppException.fromDioException(error);
    } on TypeError {
      throw const AppException(
        'Sunucudan beklenmeyen veri alındı.',
      );
    } on FormatException {
      throw const AppException(
        'Sunucudan geçersiz veri alındı.',
      );
    }
  }
}