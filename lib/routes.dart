
import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/presentation/common_error_screen.dart';
import 'package:flutter_initial_code_setup/src/presentation/screens/homescreen.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
import 'package:go_router/go_router.dart';
class FlutterInitialSetupRoutes {
  const FlutterInitialSetupRoutes._();
  static const String AuthenticationScreen = '/';
  static const String LoginScreen = '/login';
  static const String HomeScreen = '/home';
}

final single = getSingleton<AppConfigProvider>();
// go_router routes new
late final GoRouter goRouter = GoRouter(
  navigatorKey: single.navigatorKey,
  debugLogDiagnostics: true,
  requestFocus: false,
  redirectLimit: 100,
  routes: <GoRoute>[
    GoRoute(
        path: "/", builder: (context, state) => const Homescreen()),
    // GoRoute(
    //     name: LoginScreen.routeName,
    //     path: "/login",
    //     builder: (context, state) => const LoginScreen()),
     
    
    //      GoRoute(
    //         name: 'monthlycalendardateselect',
    //         path: '/monthlycalendardateselect/:date',
    //         builder: (BuildContext context, GoRouterState state) {
    //           return MonthlyCalendarDateSelect(
    //               date: state.pathParameters['date']);
    //         },
    //       ),
    // GoRoute(
    //     name: "removeavailabilityScreen",
    //     path: "/removeavailabilityScreen/:selectedDate",
    //     builder: (BuildContext context, GoRouterState state) {
    //       return RemoveavailabilityScreen(
    //         date: state.pathParameters['selectedDate']!,
    //       );
    //     }),
    
    // GoRoute(
    //     name: "shifttypescreen",
    //     path: "/shifttypescreen",
    //     builder: (context, state) {
    //       final res = state.extra as Map<String, dynamic>;
    //       return ShiftTypeScreen(
    //         shiftDateList: res["arg1"],
    //         adhocOfferData: res["arg2"],
    //       );
    //     }),
    
  ],
  errorPageBuilder: (context, state) {
    return const MaterialPage(child: CommonErrorScreen());
  },
);
