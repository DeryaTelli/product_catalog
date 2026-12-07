import 'product_model.dart';

class ProductResponseModel {
  final List<ProductModel> products;
  final int total;
  final int skip;
  final int limit;

  const ProductResponseModel({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory ProductResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductResponseModel(
      products: List<ProductModel>.unmodifiable(
        (json['products'] as List).map(
          (item) => ProductModel.fromJson(
            Map<String, dynamic>.from(item as Map),
          ),
        ),
      ),
      total: json['total'] as int,
      skip: json['skip'] as int,
      limit: json['limit'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'products': products
          .map((product) => product.toJson())
          .toList(),
      'total': total,
      'skip': skip,
      'limit': limit,
    };
  }

  bool get hasMore {
    return skip + products.length < total;
  }
}