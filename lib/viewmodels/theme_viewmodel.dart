import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/theme_repository.dart';

final themeViewModelProvider =
    AsyncNotifierProvider<ThemeViewModel, ThemeMode>(
  ThemeViewModel.new,
  retry: (retryCount, error) => null,
);

final themeUpdatingProvider =
    NotifierProvider<ThemeUpdatingNotifier, bool>(
  ThemeUpdatingNotifier.new,
);

class ThemeUpdatingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setUpdating(bool value) {
    state = value;
  }
}

class ThemeViewModel extends AsyncNotifier<ThemeMode> {
  @override
  Future<ThemeMode> build() async {
    final repository = ref.watch(
      themeRepositoryProvider,
    );

    return repository.getThemeMode();
  }

  // Switch üzerinden tema değiştirme
  Future<void> setDarkMode(bool isDark) {
    return setThemeMode(
      isDark ? ThemeMode.dark : ThemeMode.light,
    );
  }

  // Tema kaydetme
  Future<void> setThemeMode(
    ThemeMode themeMode,
  ) async {
    if (state.isLoading ||
        ref.read(themeUpdatingProvider)) {
      return;
    }

    final normalizedMode = themeMode == ThemeMode.dark
        ? ThemeMode.dark
        : ThemeMode.light;

    final currentTheme = state.asData?.value;

    if (currentTheme == normalizedMode) {
      return;
    }

    final repository = ref.read(
      themeRepositoryProvider,
    );

    final updatingNotifier = ref.read(
      themeUpdatingProvider.notifier,
    );

    updatingNotifier.setUpdating(true);

    try {
      await repository.saveThemeMode(
        normalizedMode,
      );

      if (!ref.mounted) return;

      state = AsyncData(normalizedMode);
    } finally {
      if (ref.mounted) {
        updatingNotifier.setUpdating(false);
      }
    }
  }
}