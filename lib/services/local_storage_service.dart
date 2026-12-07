import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localStorageServiceProvider =
    Provider<LocalStorageService>((ref) {
  return LocalStorageService(
    SharedPreferencesAsync(),
  );
});

class LocalStorageService {
  final SharedPreferencesAsync _preferences;

  LocalStorageService(this._preferences);

  Future<String?> getString(String key) async {
    return await _preferences.getString(key);
  }

  Future<void> setString(
    String key,
    String value,
  ) async {
    await _preferences.setString(key, value);
  }

  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }

  Future<bool> containsKey(String key) async {
    return await _preferences.containsKey(key);
  }
}