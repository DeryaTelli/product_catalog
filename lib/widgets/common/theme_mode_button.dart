import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/localization/app_strings.dart';
import '../../viewmodels/theme_viewmodel.dart';

class ThemeModeButton extends ConsumerWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final themeAsync = ref.watch(
      themeViewModelProvider,
    );

    final isUpdating = ref.watch(
      themeUpdatingProvider,
    );

    final currentMode =
        themeAsync.asData?.value ??
        ThemeMode.system;

    final isBusy =
        themeAsync.isLoading || isUpdating;

    if (isBusy) {
      return const SizedBox(
        width: 48,
        child: Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
        ),
      );
    }

    return PopupMenuButton<ThemeMode>(
      tooltip: AppStrings.theme,

      icon: Icon(
        themeAsync.hasError
            ? Icons.warning_amber_rounded
            : _getIcon(currentMode),
      ),

      onSelected: (mode) async {
        try {
          await ref
              .read(themeViewModelProvider.notifier)
              .setThemeMode(mode);
        } catch (_) {
          if (!context.mounted) return;

          context.showSnackBar(
            AppStrings.themeSaveError,
          );
        }
      },

      itemBuilder: (context) {
        return [
          if (themeAsync.hasError)
            const PopupMenuItem<ThemeMode>(
              enabled: false,
              child: Text(
                AppStrings.themeLoadError,
              ),
            ),

          _buildMenuItem(
            mode: ThemeMode.system,
            currentMode: currentMode,
            title: AppStrings.systemTheme,
            icon: Icons.settings_brightness_outlined,
          ),

          _buildMenuItem(
            mode: ThemeMode.light,
            currentMode: currentMode,
            title: AppStrings.lightTheme,
            icon: Icons.light_mode_outlined,
          ),

          _buildMenuItem(
            mode: ThemeMode.dark,
            currentMode: currentMode,
            title: AppStrings.darkTheme,
            icon: Icons.dark_mode_outlined,
          ),
        ];
      },
    );
  }

  PopupMenuItem<ThemeMode> _buildMenuItem({
    required ThemeMode mode,
    required ThemeMode currentMode,
    required String title,
    required IconData icon,
  }) {
    return PopupMenuItem<ThemeMode>(
      value: mode,
      child: Row(
        children: [
          Icon(icon, size: 22),

          const SizedBox(width: 12),

          Expanded(
            child: Text(title),
          ),

          if (currentMode == mode)
            const Icon(
              Icons.check_rounded,
              size: 18,
            ),
        ],
      ),
    );
  }

  IconData _getIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return Icons.settings_brightness_outlined;

      case ThemeMode.light:
        return Icons.light_mode_outlined;

      case ThemeMode.dark:
        return Icons.dark_mode_outlined;
    }
  }
}