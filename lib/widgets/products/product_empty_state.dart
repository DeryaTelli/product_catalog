import 'package:material_ui/material_ui.dart';

import '../common/custom_empty.dart';

class ProductEmptyState extends StatelessWidget {
  const ProductEmptyState({
    super.key,
    required this.onRefresh,
    required this.onClearFilters,
  });

  final Future<void> Function() onRefresh;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: CustomEmpty(
              icon: Icons.search_off_rounded,
              title: 'Ürün bulunamadı',
              message:
                  'Farklı bir arama veya kategori '
                  'seçmeyi deneyin.',
              buttonText: 'Filtreleri temizle',
              onPressed: onClearFilters,
            ),
          ),
        ],
      ),
    );
  }
}