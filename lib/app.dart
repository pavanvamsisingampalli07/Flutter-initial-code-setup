// ignore_for_file: library_private_types_in_public_api

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_initial_code_setup/routes.dart';
import 'package:flutter_initial_code_setup/src/Blocs/homeBloc/homebloc_bloc.dart';
import 'package:flutter_initial_code_setup/src/presentation/common_error_screen.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/translation/locale_keys.g.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:flutter_initial_code_setup/src/utils/helpers.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/sized_boxes.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/theme.dart';

class App extends StatefulWidget {
  const App({Key? key}) : super(key: key);

  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final AppConfigProvider _configProvider = getSingleton<AppConfigProvider>();
//  final AliceProvider _aliceProvider = getSingleton<AliceProvider>();

  @override
  void initState() {
    super.initState();
  }

  void globalSnackbar(
      String? message,
      bool showHideButton,
      SnackBarAction? action,
      SnackBarBehavior? behavior,
      Duration? duration,
      Widget? suffix,
      Widget? prefix,
      Color? color,
      TextStyle? textStyle,
      Color? hideTextColor) {
    ScaffoldMessenger.of(_navigatorKey.currentContext!).removeCurrentSnackBar();
    ScaffoldMessenger.of(_navigatorKey.currentContext!).showSnackBar(
      SnackBar(
        backgroundColor: color,
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (prefix != null) prefix,
            FlutterInitialCodeSetupSizedBoxes.WIDTH_5,
            Expanded(
              child: Text(
                message ?? '',
                style: textStyle,
              ),
            ),
            // Flexible(
            //   child: Wrap(
            //     crossAxisAlignment: WrapCrossAlignment.center,
            //     children: [
            //       if (prefix != null) prefix,
            //       HWLSizedBoxes.WIDTH_5,
            //       Text(
            //         message ?? '', style: textStyle,
            //       ),
            //     ],
            //   ),
            // ),
            if (suffix != null) suffix,
          ],
        ),
        action: action ??
            (showHideButton
                ? SnackBarAction(
                    textColor: hideTextColor,
                    label: LocaleKeys.hide.translate(),
                    onPressed: () {
                      ScaffoldMessenger.of(_navigatorKey.currentContext!)
                          .hideCurrentSnackBar();
                    },
                  )
                : null),
        duration: duration ?? const Duration(seconds: 3),
        elevation: 4,
        behavior: behavior ?? SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _configProvider.setNavigatorKey(_navigatorKey);
    //_aliceProvider.setNavigatorKey();
    _configProvider.setGlobalSnackbar(globalSnackbar);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) => HomeblocBloc(),
        ),
      ],
      child: MaterialApp.router(
        // navigatorKey: _navigatorKey,
        routerConfig: goRouter,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        builder: (context, child) {
          ErrorWidget.builder =
              (FlutterErrorDetails errorDetails) => CommonErrorScreen(
                    errorMessage: errorDetails.exceptionAsString(),
                  );
          return Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
              child: child!,
            ),
          );
        },
        debugShowCheckedModeBanner: false,
        /*  routeInformationParser: HWLRouter.returnRouter().routeInformationParser,
          routerDelegate: HWLRouter.returnRouter().routerDelegate,
          routeInformationProvider:
              HWLRouter.returnRouter().routeInformationProvider, */
        // initialRoute: Routes.AuthenticationScreen,
        // onGenerateRoute: HWLRouter.generateRoute,
        theme: FlutterInitialCodeSetupTheme.getTheme(),
        themeMode: ThemeMode.light,
      ),
    );
  }
}
