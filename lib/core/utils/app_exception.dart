import 'package:dio/dio.dart';

class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, {this.statusCode});

  factory AppException.fromDioException(DioException exception) {
    final statusCode = exception.response?.statusCode;

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const AppException(
          'Bağlantı zaman aşımına uğradı. '
          'Lütfen tekrar deneyin.',
        );

      case DioExceptionType.connectionError:
        return const AppException('İnternet bağlantınızı kontrol edin.');

      case DioExceptionType.badCertificate:
        return const AppException('Güvenli bağlantı kurulamadı.');

      case DioExceptionType.badResponse:
        return AppException(
          _getStatusMessage(statusCode),
          statusCode: statusCode,
        );

      case DioExceptionType.cancel:
        return const AppException('İstek iptal edildi.');

      case DioExceptionType.unknown:
        return const AppException('Beklenmeyen bir bağlantı hatası oluştu.');
    }
  }

  static String _getStatusMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Geçersiz istek gönderildi.';

      case 401:
        return 'Bu işlem için yetkiniz bulunmuyor.';

      case 403:
        return 'Bu kaynağa erişim engellendi.';

      case 404:
        return 'Aradığınız ürün bulunamadı.';

      case 429:
        return 'Çok fazla istek gönderildi. '
            'Lütfen daha sonra tekrar deneyin.';

      case 500:
      case 502:
      case 503:
      case 504:
        return 'Sunucu kaynaklı bir hata oluştu. '
            'Lütfen tekrar deneyin.';

      default:
        return 'Veriler alınırken bir hata oluştu.';
    }
  }

  static String messageOf(Object error) {
    if (error is AppException) {
      return error.message;
    }

    return 'Beklenmeyen bir hata oluştu. '
        'Lütfen tekrar deneyin.';
  }

  @override
  String toString() => message;
}
