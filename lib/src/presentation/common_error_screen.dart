import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/presentation/common/buttons/elevated_buttons.dart';
import 'package:flutter_initial_code_setup/src/presentation/common/buttons/outlined_button.dart';
import 'package:flutter_initial_code_setup/src/presentation/common/custom_text.dart';
import 'package:flutter_initial_code_setup/src/presentation/common/error_widget.dart';
import 'package:flutter_initial_code_setup/src/translation/locale_keys.g.dart';
import 'package:flutter_initial_code_setup/src/utils/helpers.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/edge_insets.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/images.dart';
import 'package:go_router/go_router.dart';

class CommonErrorScreen extends StatelessWidget {
  final String? errorMessage;
  const CommonErrorScreen({
    Key? key,
    this.errorMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FlutterInitialSetupErrorWidget(
          errorMessage: LocaleKeys.somethingWentWrong.translate(),
          errorImage: FlutterInitialCodeSetupImages.notFoundImage,
          errorRetryButton: FlutterInitialCodeSetupElevatedButton(
            padding: FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_20.add(FlutterInitialCodeSetupEdgeInsets.VERTICAL_10),
            label: const CustomText(title: "Back"),
            margin: FlutterInitialCodeSetupEdgeInsets.LEFT_10,
            onPressed: () {
              context.pop(context);
            },
          ),
          errorAlternativeButton: FlutterInitialCodeSetupOutlinedButton(
            padding: FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_20.add(FlutterInitialCodeSetupEdgeInsets.VERTICAL_10),
            margin: FlutterInitialCodeSetupEdgeInsets.RIGHT_10,
            label: const CustomText(title: "Restart App"),
            onPressed: () {},
          ),
          extraError: Padding(
            padding: FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_25,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        errorMessage?.handleOverflow(200) ??
                            "Oops! you landed somewhere you shouldn't!",
                        style:
                            Theme.of(context).textTheme.bodyLarge!.copyWith(),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
