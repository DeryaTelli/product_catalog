import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../models/category_model.dart';

class CategoryFilter extends StatelessWidget {
  final List<CategoryModel> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onCategorySelected;

  static const Color primarySeed = Color(0xFFFE8800);

  const CategoryFilter({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

          child: Container(
            height: 52,
            padding: const EdgeInsets.all(5),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),

              color: isDark ? const Color(0xB32C2C2E) : const Color(0xB3E5E5EA),

              border: Border.all(
                color: isDark
                    ? Colors.white.withAlpha(30)
                    : Colors.white.withAlpha(160),
                width: 1,
              ),
            ),

            child: ListView.separated(
              scrollDirection: Axis.horizontal,

              physics: const BouncingScrollPhysics(),

              padding: EdgeInsets.zero,

              itemCount: categories.length + 1,

              separatorBuilder: (context, index) {
                return const SizedBox(width: 4);
              },

              itemBuilder: (context, index) {
                final isAllCategory = index == 0;

                final category = isAllCategory ? null : categories[index - 1];

                final slug = category?.slug;
                final label = category?.name ?? 'Tümü';

                final isSelected = selectedCategory == slug;

                return Semantics(
                  selected: isSelected,
                  button: true,

                  child: Material(
                    color: Colors.transparent,

                    child: InkWell(
                      borderRadius: BorderRadius.circular(28),

                      onTap: () {
                        onCategorySelected(slug);
                      },

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutCubic,

                        padding: const EdgeInsets.symmetric(horizontal: 18),

                        alignment: Alignment.center,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),

                          color: isSelected
                              ? isDark
                                    ? Colors.white.withAlpha(45)
                                    : Colors.white.withAlpha(220)
                              : Colors.transparent,
                        ),

                        child: Text(
                          label,

                          style: TextStyle(
                            fontSize: 14,

                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,

                            color: isSelected
                                ? primarySeed
                                : isDark
                                ? Colors.white70
                                : const Color(0xFF3C3C43),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
