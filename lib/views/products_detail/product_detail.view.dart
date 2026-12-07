import 'package:material_ui/material_ui.dart';

class ProductDetailView extends StatelessWidget {
  final int productId;

  const ProductDetailView({
    super.key,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
      ),
      body: Center(
        child: Text('Ürün ID: $productId'),
      ),
    );
  }
}
