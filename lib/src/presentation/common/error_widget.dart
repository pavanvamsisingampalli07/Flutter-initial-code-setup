// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/presentation/common/buttons/elevated_buttons.dart';
import 'package:flutter_initial_code_setup/src/presentation/common/custom_text.dart';
import 'package:flutter_initial_code_setup/src/translation/locale_keys.g.dart';
import 'package:flutter_initial_code_setup/src/utils/helpers.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/edge_insets.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/sized_boxes.dart';

class FlutterInitialSetupErrorWidget extends StatefulWidget {
  final String errorMessage;
  final void Function()? onRetryPressed;
  final Widget? extraError;
  final double? height;
  final String? errorImage;
  final Widget? errorRetryButton;
  final Widget? errorAlternativeButton;

  const FlutterInitialSetupErrorWidget({
    Key? key,
    required this.errorMessage,
    this.onRetryPressed,
    this.extraError,
    this.height,
    this.errorImage,
    this.errorRetryButton,
    this.errorAlternativeButton,
  }) : super(key: key);

  @override
  _FlutterInitialSetupErrorWidgetState createState() => _FlutterInitialSetupErrorWidgetState();
}

class _FlutterInitialSetupErrorWidgetState extends State<FlutterInitialSetupErrorWidget> {
  // List<String> images = [Images.errorImage1, Images.errorImage2];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Container(
        //   padding: FlutterInitialCodeSetupEdgeInsets.ALL_20,
        //   child: Image.asset(
        //     widget.errorImage ?? images[Random().nextInt(images.length)],
        //     height: widget.height ?? displayHeight(context) * 0.2,
        //   ),
        // ),
        Text(
          widget.errorMessage,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
          textAlign: TextAlign.center,
        ),
        if (widget.extraError != null) ...[
          FlutterInitialCodeSetupSizedBoxes.HEIGHT_15,
          widget.extraError!,
        ],
        FlutterInitialCodeSetupSizedBoxes.HEIGHT_15,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            widget.errorAlternativeButton ?? const SizedBox(),
            widget.errorRetryButton ??
                FlutterInitialCodeSetupElevatedButton(
                    onPressed: widget.onRetryPressed,
                    padding: FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_25
                        .add(FlutterInitialCodeSetupEdgeInsets.VERTICAL_10),
                    label: CustomText(title: LocaleKeys.retry.translate())),
          ],
        ),
      ],
    );
  }
}
