class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage;
  final int stock;
  final String category;
  final String thumbnail;
  final List<String> images;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.stock,
    required this.category,
    required this.thumbnail,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      discountPercentage:
          (json['discountPercentage'] as num).toDouble(),
      stock: json['stock'] as int,
      category: json['category'] as String,
      thumbnail: json['thumbnail'] as String,
      images: List<String>.unmodifiable(
        (json['images'] as List).cast<String>(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'discountPercentage': discountPercentage,
      'stock': stock,
      'category': category,
      'thumbnail': thumbnail,
      'images': images,
    };
  }
}