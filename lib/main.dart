import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_initial_code_setup/app.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_settings_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/easy_localization_provider.dart';
import 'package:flutter_initial_code_setup/setup.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:flutter_initial_code_setup/src/utils/logger.dart';
import 'package:provider/provider.dart';


class SimpleBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    logger(event!);
  }

  @override
  void onTransition(
      Bloc<dynamic, dynamic> bloc, Transition<dynamic, dynamic> transition) {
    super.onTransition(bloc, transition);
    logger('##$transition');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    logES(error, stackTrace);
  }
}

void main() async {
  // ensure that the Flutter SkyEngine has fully initialized before the
  // runZoneGuarded declaration
  WidgetsFlutterBinding.ensureInitialized();
  await setupResources();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  //await Upgrader.clearSavedSettings();

  // set up app logging
  // to catch flutter sdk framework errors
  FlutterError.onError = (FlutterErrorDetails details) async {};

  runZonedGuarded<Future<void>>(
    () async {
      Bloc.observer = SimpleBlocObserver();
      runApp(
        getSingleton<EasyLocalizationProvider>().easyLocalization(
          path: 'assets/translations',
          supportedLocales: [const Locale('en', '')],
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider(
                  create: (_) => AppSettingsProvider()..setup()),
            ],
            child: const App(),
          ),
        ),
      );
    },
    // ignore: no-empty-block
    (Object error, StackTrace stack) {
      logES(error, stack);
    },
    zoneSpecification: ZoneSpecification(
      // Intercept all print calls
      print: (self, parent, zone, line) async {
        // Include a timestamp and the name of the App
        final messageToLog = "[${DateTime.now()}] $line $zone";
        // privacy prohibited stuff
        parent.print(zone, messageToLog);
      },
    ),
  );
}
