import 'dart:io';

import 'package:alice/alice.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';

// import 'package:alice/alice.dart';

class AliceProvider {
   Alice? _alice;

  AliceProvider() {
    _alice = Alice(
      showNotification: true,
      showShareButton: true,
      // darkTheme: true,
    );
  }

  void setNavigatorKey() {
     _alice?.setNavigatorKey(getSingleton<AppConfigProvider>().navigatorKey);
  }

  void setHttpClient(HttpClientRequest request) {
     _alice?.onHttpClientRequest(request);
  }

  Alice? getAlice() {
    return _alice;
  }
}
