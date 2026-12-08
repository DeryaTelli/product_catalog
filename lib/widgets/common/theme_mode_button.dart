import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_strings.dart';
import '../../viewmodels/theme_viewmodel.dart';

import 'custom_result_dialog.dart';

class ThemeModeButton extends ConsumerWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final themeAsync = ref.watch(
      themeViewModelProvider,
    );

    final isUpdating = ref.watch(
      themeUpdatingProvider,
    );

    final currentMode =
        themeAsync.asData?.value ?? ThemeMode.light;

    final isDark = currentMode == ThemeMode.dark;

    final isBusy =
        themeAsync.isLoading || isUpdating;

    return Tooltip(
      message: isDark
          ? AppStrings.lightTheme
          : AppStrings.darkTheme,

      child: SizedBox(
        width: 64,

        child: Center(
          child: Switch(
            value: isDark,

            onChanged: isBusy
                ? null
                : (value) => _onThemeChanged(
                      context,
                      ref,
                      value,
                    ),

            activeTrackColor: colorScheme.primary,
            activeThumbColor: Colors.white,

            inactiveTrackColor: const Color(0xFFE5E5EA),
            inactiveThumbColor: Colors.white,

            trackOutlineColor:
                const WidgetStatePropertyAll(
              Colors.transparent,
            ),

            thumbIcon:
                WidgetStateProperty.resolveWith<Icon?>(
              (states) {
                final selected = states.contains(
                  WidgetState.selected,
                );

                return Icon(
                  selected
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,

                  size: 16,

                  color: selected
                      ? colorScheme.primary
                      : const Color(0xFF838383),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onThemeChanged(
    BuildContext context,
    WidgetRef ref,
    bool isDark,
  ) async {
    try {
      await ref
          .read(themeViewModelProvider.notifier)
          .setDarkMode(isDark);
    } catch (_) {
      if (!context.mounted) return;

      await CustomResultDialog.show(
        context,
        title: AppStrings.operationFailed,
        description: AppStrings.themeSaveError,
        fallbackIcon: Icons.error_outline_rounded,
        fallbackIconColor:
            Theme.of(context).colorScheme.error,
      );
    }
  }
}