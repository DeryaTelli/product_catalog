import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';

class CustomResultDialog extends StatelessWidget {
  final String title;
  final String description;
  final String? animationAsset;
  final String buttonText;

  final IconData fallbackIcon;
  final Color? fallbackIconColor;

  final bool repeatAnimation;

  const CustomResultDialog({
    super.key,
    required this.title,
    required this.description,
    this.animationAsset,
    this.buttonText = AppStrings.confirm,
    this.fallbackIcon = Icons.info_outline_rounded,
    this.fallbackIconColor,
    this.repeatAnimation = true,
  });


  static Future<void> show(
    BuildContext context, {
    required String title,
    required String description,
    String? animationAsset,
    String buttonText = AppStrings.confirm,
    IconData fallbackIcon = Icons.info_outline_rounded,
    Color? fallbackIconColor,
    bool repeatAnimation = true,
  }) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => CustomResultDialog(
        title: title,
        description: description,
        animationAsset: animationAsset,
        buttonText: buttonText,
        fallbackIcon: fallbackIcon,
        fallbackIconColor: fallbackIconColor,
        repeatAnimation: repeatAnimation,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Dialog(
      elevation: 0,

      backgroundColor: isDark
          ? AppColors.darkCardBackground
          : AppColors.lightCardBackground,

      surfaceTintColor: Colors.transparent,

      insetPadding: const EdgeInsets.symmetric(
        horizontal: 28,
        vertical: 24,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),

      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 360,
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              _buildVisual(context),

              const SizedBox(height: 4),

              _buildTitle(context),

              const SizedBox(height: 12),

              _buildDescription(context),

              const SizedBox(height: 12),

              _buildCloseButton(context),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildVisual(BuildContext context) {
    final asset = animationAsset;

    if (asset != null && asset.isNotEmpty) {
      return Lottie.asset(
        asset,
        width: 140,
        height: 140,
        fit: BoxFit.contain,
        animate: true,
        repeat: repeatAnimation,
        reverse: false,
      );
    }

    final color = fallbackIconColor ??
        Theme.of(context).colorScheme.primary;

    return SizedBox(
      height: 140,

      child: Center(
        child: Container(
          width: 76,
          height: 76,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.10),
          ),

          child: Icon(
            fallbackIcon,
            color: color,
            size: 36,
          ),
        ),
      ),
    );
  }

  // Title
  Widget _buildTitle(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      title,
      textAlign: TextAlign.center,

      style: theme.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w800,
        color: theme.colorScheme.onSurface,
      ),
    );
  }


  Widget _buildDescription(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      description,
      textAlign: TextAlign.center,

      style: theme.textTheme.bodyMedium?.copyWith(
        height: 1.6,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }


  Widget _buildCloseButton(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.centerRight,

      child: FilledButton(
        onPressed: () => Navigator.of(context).pop(),

        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: AppColors.darkTextColor,

          minimumSize: const Size(100, 36),

          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),

          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        child: Text(buttonText),
      ),
    );
  }
}