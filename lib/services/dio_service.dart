import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/api_constants.dart';
import '../core/constants/app_constants.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = DioService.createDio();

  ref.onDispose(() {
    dio.close(force: true);
  });

  return dio;
});

class DioService {
  DioService._();

  static Dio createDio() {
    return Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: AppConstants.connectTimeout,
        receiveTimeout: AppConstants.receiveTimeout,
        sendTimeout: AppConstants.connectTimeout,
        responseType: ResponseType.json,
        headers: {
          'Accept': 'application/json',
        },
      ),
    );
  }
}