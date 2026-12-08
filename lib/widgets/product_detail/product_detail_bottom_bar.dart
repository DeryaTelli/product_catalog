import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';

class ProductDetailBottomBar extends StatelessWidget {
  final VoidCallback onPurchase;

  const ProductDetailBottomBar({super.key, required this.onPurchase});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCardBackground
            : AppColors.lightCardBackground,

        border: Border(
          top: BorderSide(
            color: isDark
                ? AppColors.darkCardBorder
                : AppColors.lightCardBorder,
          ),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),

      child: SafeArea(
        top: false,

        minimum: const EdgeInsets.fromLTRB(16, 12, 16, 12),

        child: Center(
          heightFactor: 1,

          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),

            child: SizedBox(
              width: double.infinity,
              height: 54,

              child: FilledButton.icon(
                onPressed: onPurchase,

                icon: const Icon(Icons.shopping_bag_outlined, size: 22),

                label: const Text(AppStrings.buyNow),

                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,

                  foregroundColor: AppColors.darkTextColor,

                  elevation: 0,

                  textStyle: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
