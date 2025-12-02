// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/border_radius.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/colors.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/edge_insets.dart';

class FlutterInitialCodeSetupTheme {
  static ThemeData getTheme() {
    TextStyle _getTextStyle({
      required double fontSize,
      FontWeight? fontWeight,
      Color? color,
    }) {
      return TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight ?? FontWeight.w500,
        letterSpacing: 0,
        color: color ?? (FlutterInitialCodeSetupColors.BLACK),
        fontFamily: 'Poppins',
      );
    }

    return ThemeData(
      brightness: Brightness.light,
      primaryColor: FlutterInitialCodeSetupColors.PRIMARY,
      primaryColorDark: FlutterInitialCodeSetupColors.PRIMARY_DARK,
      textTheme: TextTheme(
        displayLarge: _getTextStyle(
          fontSize: 30.0,
          // fontWeight: FontWeight.bold,
        ),
        displayMedium: _getTextStyle(
          fontSize: 28.0,
        ),
        displaySmall: _getTextStyle(
          fontSize: 28.0,
        ),
        headlineMedium: _getTextStyle(
          fontSize: 24.0,
        ),
        headlineSmall: _getTextStyle(
          fontSize: 20.0,
        ),
        titleLarge: _getTextStyle(
          fontSize: 18.0,
        ),
        titleMedium: _getTextStyle(
          fontSize: 16,
          // fontWeight: FontWeight.bold,
        ),
        titleSmall: _getTextStyle(
          fontSize: 14.0,
        ),
        // will be used for labels (for form fields)
        bodyLarge: _getTextStyle(
          fontSize: 12.0,
        ),
        // will be used for default body text
        bodyMedium: _getTextStyle(
          fontSize: 11.0,
        ),
        // Smallest text or caption
        bodySmall: _getTextStyle(
          fontSize: 10.0,
        ),
        // form field error messages or any other smaller text
        labelSmall: _getTextStyle(
          fontSize: 12.0,
        ),
        labelLarge: _getTextStyle(
          fontSize: 16.0,
        ),
      ).apply(
        bodyColor: FlutterInitialCodeSetupColors.BLACK,
        displayColor: FlutterInitialCodeSetupColors.BLACK,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: FlutterInitialCodeSetupColors.PRIMARY,
        titleTextStyle: _getTextStyle(
          fontSize: 18,
          color: FlutterInitialCodeSetupColors.WHITE,
          fontWeight: FontWeight.bold,
        ),
      ),
      colorScheme: const ColorScheme.light(
        primary: FlutterInitialCodeSetupColors.PRIMARY,
        onPrimary: FlutterInitialCodeSetupColors.WHITE,
        secondary: FlutterInitialCodeSetupColors.LIGHT_BLUE,
        background: FlutterInitialCodeSetupColors.CANVAS,
        onBackground: FlutterInitialCodeSetupColors.PRIMARY,
        primaryContainer: FlutterInitialCodeSetupColors.RED,
        secondaryContainer: FlutterInitialCodeSetupColors.GREEN,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          backgroundColor: FlutterInitialCodeSetupColors.PRIMARY,
          padding: FlutterInitialCodeSetupEdgeInsets.VERTICAL_15,
          textStyle: _getTextStyle(
            fontSize: 16,
            color: FlutterInitialCodeSetupColors.WHITE,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(
            color: FlutterInitialCodeSetupColors.PRIMARY,
            width: 0.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          backgroundColor: FlutterInitialCodeSetupColors.PRIMARY,
          padding: FlutterInitialCodeSetupEdgeInsets.VERTICAL_15,
          textStyle: _getTextStyle(
            fontSize: 16,
            color: FlutterInitialCodeSetupColors.PRIMARY,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: const OutlineInputBorder(
          borderSide: BorderSide(
            color: FlutterInitialCodeSetupColors.PRIMARY,
            width: 1,
          ),
          borderRadius: BorderRadius.all(FlutterInitialCodeSetupBorderRadius.CIRCULAR_50),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(FlutterInitialCodeSetupBorderRadius.CIRCULAR_50),
          borderSide: BorderSide(
            color: FlutterInitialCodeSetupColors.PRIMARY,
            width: 1.5,
          ),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: FlutterInitialCodeSetupColors.PRIMARY,
            width: 0.1,
          ),
          borderRadius: BorderRadius.all(FlutterInitialCodeSetupBorderRadius.CIRCULAR_50),
        ),
        hintStyle: _getTextStyle(
          fontSize: 14,
          color: FlutterInitialCodeSetupColors.GREY,
        ),
      ),
    );
  }
}
