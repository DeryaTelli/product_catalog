import 'package:material_ui/material_ui.dart';
import '../../models/category_model.dart';

class CategoryFilter extends StatelessWidget {
  final List<CategoryModel> categories;

  final String? selectedCategory;

  final ValueChanged<String?> onCategorySelected;

  const CategoryFilter({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),

        itemCount: categories.length + 1,

        separatorBuilder: (context, index) {
          return const SizedBox(width: 8);
        },

        itemBuilder: (context, index) {
          final isAllCategory = index == 0;

          final category = isAllCategory
              ? null
              : categories[index - 1];

          final slug = category?.slug;

          final label = category?.name ?? 'Tümü';

          final isSelected =
              selectedCategory == slug;

          return Center(
            child: ChoiceChip(
              label: Text(label),

              selected: isSelected,

              showCheckmark: false,

              selectedColor:
                  colorScheme.primaryContainer,

              backgroundColor: colorScheme.surface,

              side: BorderSide(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
              ),

              labelStyle: TextStyle(
                fontWeight: isSelected
                    ? FontWeight.w600
                    : FontWeight.normal,

                color: isSelected
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.onSurface,
              ),

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(24),
              ),

              onSelected: (_) {
                onCategorySelected(slug);
              },
            ),
          );
        },
      ),
    );
  }
}