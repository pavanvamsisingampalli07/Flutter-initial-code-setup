// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/edge_insets.dart';

class FlutterInitialCodeSetupOutlinedButton extends StatefulWidget {
  final void Function()? onPressed;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final bool isEnabled;
  final Widget label;
  const FlutterInitialCodeSetupOutlinedButton({
    Key? key,
    this.onPressed,
    this.margin,
    this.padding,
    required this.label,
    this.isEnabled = true,
  }) : super(key: key);

  @override
  _FlutterInitialCodeSetupOutlinedButtonState createState() => _FlutterInitialCodeSetupOutlinedButtonState();
}

class _FlutterInitialCodeSetupOutlinedButtonState extends State<FlutterInitialCodeSetupOutlinedButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.margin ?? FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_20,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: widget.padding,
        ),
        onPressed: widget.isEnabled ? widget.onPressed : null,
        child: widget.label,
      ),
    );
  }
}
