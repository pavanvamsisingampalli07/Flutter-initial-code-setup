import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/secure_storage_provider.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';

class AppSettingsProvider with ChangeNotifier {
  bool _isLoggedIn = false;

  final _secureStorageProvider = getSingleton<SecureStorageProvider>();
  bool get isLoggedIn => _isLoggedIn;

  void setup() async {
    _isLoggedIn =
        await _secureStorageProvider.read(key: 'isLoggedIn') == 'true';

    notifyListeners();
  }
}
