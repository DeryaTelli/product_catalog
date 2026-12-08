import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../common/custom_empty.dart';

class FavoriteEmptyState extends StatelessWidget {
  const FavoriteEmptyState({super.key, required this.onBackToProducts});

  final VoidCallback onBackToProducts;

  @override
  Widget build(BuildContext context) {
    return CustomEmpty(
      icon: Icons.favorite_border_rounded,
      title: AppStrings.emptyFavoritesTitle,
      message: AppStrings.emptyFavoritesMessage,
      buttonText: AppStrings.backToProducts,
      onPressed: onBackToProducts,
    );
  }
}
