import 'package:material_ui/material_ui.dart';

import 'product_search_bar.dart';

class ProductListHeader extends StatelessWidget {
  const ProductListHeader({
    super.key,
    required this.controller,
    required this.onSearchChanged,
    required this.onClearSearch,
  });

  final TextEditingController controller;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            16, 8, 16, 0,
          ),
          child: Text(
            'Beğendiğin ürünleri keşfet.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: ProductSearchBar(
            controller: controller,
            onChanged: onSearchChanged,
            onClear: onClearSearch,
          ),
        ),
      ],
    );
  }
}