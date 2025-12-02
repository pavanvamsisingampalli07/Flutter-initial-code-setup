// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/edge_insets.dart';

class FlutterInitialCodeSetupElevatedButton extends StatefulWidget {
  final void Function()? onPressed;
  final Widget label;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool? isEnabled;
  final Color? backgroundColor;

  const FlutterInitialCodeSetupElevatedButton({
    Key? key,
    required this.label,
    this.onPressed,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.isEnabled = true,
  }) : super(key: key);

  @override
  _FlutterInitialCodeSetupElevatedButtonState createState() => _FlutterInitialCodeSetupElevatedButtonState();
}

class _FlutterInitialCodeSetupElevatedButtonState extends State<FlutterInitialCodeSetupElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: widget.backgroundColor != null
          ? ThemeData(
              primaryColor: widget.backgroundColor,
            )
          : Theme.of(context),
      child: Container(
        padding: widget.margin ?? FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_20,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: widget.padding,
          ),
          onPressed: widget.isEnabled! ? widget.onPressed : null,
          child: widget.label,
        ),
      ),
    );
  }
}
