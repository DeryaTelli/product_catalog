class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://dummyjson.com';

  static const String products = '/products';

  static const String searchProducts =
      '/products/search';

  static const String categories =
      '/products/categories';

  static String productDetail(int id) {
    return '$products/$id';
  }

  static String productsByCategory(String category) {
    return '$products/category/${Uri.encodeComponent(category)}';
  }
}