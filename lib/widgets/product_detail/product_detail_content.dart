import 'package:material_ui/material_ui.dart';

import '../../models/product_model.dart';

import 'product_detail_info.dart';
import 'product_image_slider.dart';

class ProductDetailContent extends StatelessWidget {
  const ProductDetailContent({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProductImageSlider(
                key: ValueKey(product.id),
                images: product.images,
                thumbnail: product.thumbnail,
              ),

              const SizedBox(height: 24),

              ProductDetailInfo(
                product: product,
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}