import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/translation/locale_keys.g.dart';
import 'package:flutter_initial_code_setup/src/utils/environments.dart';
import 'package:flutter_initial_code_setup/src/utils/exceptions.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:flutter_initial_code_setup/src/utils/helpers.dart';

import '../../utils/logger.dart';

class ConnectivityProvider {
  bool offlineShown = false;
  final Connectivity _connectivity = Connectivity();
  final _configProvider = getSingleton<AppConfigProvider>();

  Future<bool> checkAPIStatus() async {
    final result = await InternetAddress.lookup(
      _configProvider.apiBaseUrl.replaceAll('https://', ''),
    );
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  }

  Future<void> update(ConnectivityResult result) async {
    bool isOnline = false;
    try {
      isOnline = await checkAPIStatus();
    } on SocketException catch (_) {
      isOnline = false;
    }
    if (!isOnline && !offlineShown) {
      offlineShown = true;
    }
    if (isOnline) {
      logger('CONNECTED TO: ${_configProvider.apiBaseUrl}');
    } else {
      logger('DISCONNECTED FROM: ${_configProvider.apiBaseUrl}');
    }
    if (offlineShown) {
      showSnackBar(
        message: '${LocaleKeys.internetConnection.translate()} ${isOnline
                ? LocaleKeys.backOnline.translate()
                : LocaleKeys.offline.translate()}',color: Colors.black
      );
    }
  }

  Future<void> initialize() async {
    _connectivity.onConnectivityChanged.listen(update);
  }

  Future<bool> checkConnection() async {
    ConnectivityResult result = await _connectivity.checkConnectivity();
    if (result == ConnectivityResult.wifi ||
        result == ConnectivityResult.mobile) {
      try {
        if (_configProvider.environment == Environments.POC) {
          return true;
        }
        return checkAPIStatus();
      } on SocketException catch (e, st) {
        logES(e, st);
        throw NetworkException(message: e.toString());
      }
    }
    return false;
  }

  Future<bool> checkURL(String url) async {
    final result = await InternetAddress.lookup(
        _configProvider.apiBaseUrl.replaceAll('https://', ''));
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  }
}
