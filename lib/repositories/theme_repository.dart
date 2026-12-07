import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../services/local_storage_service.dart';

final themeRepositoryProvider =
    Provider<ThemeRepository>((ref) {
  final storage = ref.watch(
    localStorageServiceProvider,
  );

  return ThemeRepository(storage);
});

class ThemeRepository {
  final LocalStorageService _storage;

  ThemeRepository(this._storage);

  Future<ThemeMode> getThemeMode() async {
    final savedTheme = await _storage.getString(
      AppConstants.themeStorageKey,
    );

    switch (savedTheme) {
      case 'light':
        return ThemeMode.light;

      case 'dark':
        return ThemeMode.dark;

      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  Future<void> saveThemeMode(
    ThemeMode themeMode,
  ) async {
    await _storage.setString(
      AppConstants.themeStorageKey,
      themeMode.name,
    );
  }
}