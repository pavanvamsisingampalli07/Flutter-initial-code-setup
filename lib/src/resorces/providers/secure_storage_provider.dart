import 'package:flutter_initial_code_setup/src/utils/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SecureStorageProvider {
  SharedPreferences? _sharedPrefs;

  Future<void> loadPreferences() async {
    _sharedPrefs = await SharedPreferences.getInstance();
  }

  Future<void> add({required String key, String? value}) async {
    logger("WROTE KEY: $key, VALUE: $value");
    await _sharedPrefs?.setString(key, value ?? '');
  }

  Future<String?> read({required String key}) async {
    final value = _sharedPrefs?.get(key)?.toString();
    logger("READ KEY: $key, VALUE: $value");
    if (value?.isEmpty ?? false) {
      return null;
    }
    return value;
  }

  Future<void> remove({required String key}) async {
    await _sharedPrefs?.remove(key);
  }

  // Future<void> removeAllKeys() async {
  //   await _sharedPrefs?.clear();
  // }
}
