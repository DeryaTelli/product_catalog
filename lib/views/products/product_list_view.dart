import 'package:material_ui/material_ui.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürünler'),
        centerTitle: false,
      ),
      body: const Center(
        child: Text('Ürünler burada listelenecek'),
      ),
    );
  }
}
