class AppConstants {
  AppConstants._();

  static const String appName = 'Mini Product Catalog';

  static const int pageSize = 20;

  static const Duration searchDebounceDuration =
      Duration(milliseconds: 400);

  static const Duration connectTimeout =
      Duration(seconds: 15);

  static const Duration receiveTimeout =
      Duration(seconds: 15);

  static const String favoritesStorageKey =
      'favorite_products';
}