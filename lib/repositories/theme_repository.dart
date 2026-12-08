import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../services/local_storage_service.dart';

final themeRepositoryProvider = Provider<ThemeRepository>((ref) {
  final storage = ref.watch(localStorageServiceProvider);

  return ThemeRepository(storage);
});

class ThemeRepository {
  final LocalStorageService _storage;

  ThemeRepository(this._storage);

  Future<ThemeMode> getThemeMode() async {
    final savedTheme = await _storage.getString(AppConstants.themeStorageKey);

    return savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> saveThemeMode(ThemeMode themeMode) async {
    final normalizedMode = themeMode == ThemeMode.dark
        ? ThemeMode.dark
        : ThemeMode.light;

    await _storage.setString(AppConstants.themeStorageKey, normalizedMode.name);
  }
}
