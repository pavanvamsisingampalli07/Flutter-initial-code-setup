import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/app_config_provider.dart';
import 'package:flutter_initial_code_setup/src/resorces/providers/easy_localization_provider.dart';
import 'package:flutter_initial_code_setup/src/utils/get_it.dart';
const SPLASH_SCREEN_TIME = 3700;

Size displaySize(BuildContext context) {
  return MediaQuery.of(context).size;
}

double displayHeight(BuildContext context) {
  return displaySize(context).height;
}

String capitalizeSentence(String wordsString) {
  wordsString = wordsString.toLowerCase();
  var wordList = wordsString.split(' ');
  return wordList.map((e) => capitalizeSingleWord(e)).join(' ');
}

double displayWidth(BuildContext context) {
  return displaySize(context).width;
}

void showSnackBar({
  String? message,
  bool showHideButton = true,
  SnackBarAction? action,
  SnackBarBehavior? behavior,
  Duration? duration,
  Widget? suffix,
  Widget? prefix,
  Color? color,
  TextStyle? textStyle,
   Color? hideTextColor
}) {
  getSingleton<AppConfigProvider>().globalSnackbar(
    message,
    showHideButton,
    action,
    behavior,
    duration,
    suffix,
    prefix,
    color,
    textStyle,
    hideTextColor
  );
}

String capitalizeSingleWord(String word) {
  if (word.isEmpty) {
    return word;
  } else if (word.length == 1) {
    return word[0].toUpperCase();
  } else {
    return '${word[0].toUpperCase()}${word.substring(1)}';
  }
}

extension StringExtensions on String {
  String translate({Map<String, String>? namedArgs}) {
    String retString = this;
    try {
      retString =
          getSingleton<EasyLocalizationProvider>().translate(this, namedArgs);
      return retString;
    } catch (_) {
      return retString;
    }
  }

  String capitalize() => capitalizeSentence(this);

  String handleOverflow(int length) {
    return this.length > length ? '${substring(0, length)}...' : this;
  }
}
