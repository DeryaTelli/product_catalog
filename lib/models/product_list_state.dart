import 'product_model.dart';

class ProductListState {
  final List<ProductModel> products;

  final int total;

  final int nextSkip;

  final bool hasMore;

  final bool isLoadingMore;

  final String? loadMoreError;

  const ProductListState({
    required this.products,
    required this.total,
    required this.nextSkip,
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  ProductListState copyWith({
    List<ProductModel>? products,
    int? total,
    int? nextSkip,
    bool? hasMore,
    bool? isLoadingMore,
    String? loadMoreError,
    bool clearLoadMoreError = false,
  }) {
    return ProductListState(
      products: products == null
          ? this.products
          : List<ProductModel>.unmodifiable(products),
      total: total ?? this.total,
      nextSkip: nextSkip ?? this.nextSkip,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore:
          isLoadingMore ?? this.isLoadingMore,
      loadMoreError: clearLoadMoreError
          ? null
          : loadMoreError ?? this.loadMoreError,
    );
  }
}