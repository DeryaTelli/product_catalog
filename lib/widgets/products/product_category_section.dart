import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/category_viewmodel.dart';
import 'category_filter.dart';

class ProductCategorySection extends ConsumerWidget {
  const ProductCategorySection({
    super.key,
    required this.onCategorySelected,
  });

  final ValueChanged<String?> onCategorySelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(
      categoryViewModelProvider,
    );

    final selectedCategory = ref.watch(
      selectedCategoryProvider,
    );

    return categoriesAsync.when(
      loading: () => const SizedBox(
        height: 56,
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
        ),
      ),

      error: (_, _) => Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        child: Row(
          children: [
            const Expanded(
              child: Text(
                'Kategoriler yüklenemedi.',
              ),
            ),

            if (selectedCategory != null)
              TextButton(
                onPressed: () =>
                    onCategorySelected(null),
                child: const Text(
                  'Filtreyi kaldır',
                ),
              ),

            IconButton(
              tooltip: 'Kategorileri tekrar yükle',
              onPressed: () => ref.invalidate(
                categoryViewModelProvider,
              ),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
      ),

      data: (categories) => CategoryFilter(
        categories: categories,
        selectedCategory: selectedCategory,
        onCategorySelected: onCategorySelected,
      ),
    );
  }
}