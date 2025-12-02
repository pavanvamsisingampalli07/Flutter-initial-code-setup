import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_info_provider.dart';
import 'package:flutter_initial_code_setup/src/utils/environments.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:flutter_initial_code_setup/src/utils/logger.dart';

class AppConfigProvider {
  late String _appVersion;
  late String _appVersionNormalizedString;
  late String _environment;
  late GlobalKey<NavigatorState> _navigatorKey;
  late void Function(
    String? message,
    bool showHideButton,
    SnackBarAction? action,
    SnackBarBehavior? behavior,
    Duration? duration,
    Widget? suffix,
    Widget? prefix,
    Color? color,
    TextStyle? textStyle,
    Color? hideTextColor
  ) _globalSnackbar;

  String get apiBaseUrl => "https://qa2.hwlmsp.com/shiftrock"; // QA@


  String get environment => _environment;
  String get appVersion => _appVersion;
  String get appVersionNormalizedString => "0.0.1";
  String get platform => Platform.operatingSystem;
  String get applicationType => 'Skejuul';
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;
  void Function(
    String? message,
    bool showHideButton,
    SnackBarAction? action,
    SnackBarBehavior? behavior,
    Duration? duration,
    Widget? suffix,
    Widget? prefix,
    Color? color,
    TextStyle? textStyle,
    Color? hideTextColor
  ) get globalSnackbar => _globalSnackbar;

  Future<void> loadConfig() async {
    try {
      const mode =
          String.fromEnvironment('ENVIRONMENT', defaultValue: Environments.POC);

      _environment = mode;
      _appVersion = getSingleton<AppInfoProvider>().appVersion;
      _appVersionNormalizedString = _appVersion.split('.').join('');

      String forceOverrideAppVersion = String.fromEnvironment('APP_VERSION',
          defaultValue: _appVersionNormalizedString);

      if (forceOverrideAppVersion.isNotEmpty) {
        _appVersionNormalizedString = forceOverrideAppVersion;
      }
    } catch (e, st) {
      logES(e, st);
    }
  }

  void setNavigatorKey(key) {
    _navigatorKey = key;
  }

  void setGlobalSnackbar(
      void Function(
    String? message,
    bool showHideButton,
    SnackBarAction? action,
    SnackBarBehavior? behavior,
    Duration? duration,
    Widget? suffix,
    Widget? prefix,
    Color? color,
    TextStyle? textStyle,
    Color? hideTextColor

  )
          globalSnackbar) {
    _globalSnackbar = globalSnackbar;
  }
}
