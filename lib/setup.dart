import 'package:flutter_initial_code_setup/src/resorces/providers/alice_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/api_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_info_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/capture_image_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/connectivity_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/easy_localization_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/flutter_toast_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/secure_storage_provider.dart';
import 'package:get_it/get_it.dart';

final _serviceLocator = GetIt.instance;

Future<void> setupResources() async {
  await _setupRepositories();
  await _setupProviders();
  await _setupConfig();
  // await _serviceLocator.get<SecureStorageProvider>().removeAllKeys();
}

Future<void> _setupRepositories() async {
  // _serviceLocator.registerLazySingleton(() => AuthenticationRepository());
}

Future<void> _setupProviders() async {
    _serviceLocator.registerSingleton<AliceProvider>(AliceProvider());

  _serviceLocator
      .registerSingleton<EasyLocalizationProvider>(EasyLocalizationProvider());
  _serviceLocator
      .registerSingleton<FlutterToastProvider>(FlutterToastProvider());
  _serviceLocator.registerSingleton<AppConfigProvider>(AppConfigProvider());
  _serviceLocator
      .registerSingleton<ConnectivityProvider>(ConnectivityProvider());
  _serviceLocator.registerSingleton<APIProvider>(APIProvider());
  _serviceLocator.registerSingleton<AppInfoProvider>(AppInfoProvider());
  _serviceLocator
      .registerSingleton<SecureStorageProvider>(SecureStorageProvider());
  _serviceLocator
      .registerSingleton<CaptureImageProvider>(CaptureImageProvider());
}

Future<void> _setupConfig() async {
  await _serviceLocator.get<AppInfoProvider>().setupAppInfo();
  await _serviceLocator.get<SecureStorageProvider>().loadPreferences();
  await _serviceLocator.get<AppConfigProvider>().loadConfig();
  await _serviceLocator.get<EasyLocalizationProvider>().ensureInitialized();
}
