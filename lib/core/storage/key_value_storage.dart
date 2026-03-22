import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KeyValueStorage {
  const KeyValueStorage(this._preferences);

  final SharedPreferences _preferences;

  String? getString(String key) => _preferences.getString(key);

  Future<bool> setString(String key, String value) {
    return _preferences.setString(key, value);
  }

  Future<bool> remove(String key) {
    return _preferences.remove(key);
  }
}

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

final keyValueStorageProvider = Provider<AsyncValue<KeyValueStorage>>((ref) {
  final preferences = ref.watch(sharedPreferencesProvider);

  return preferences.whenData(KeyValueStorage.new);
});

