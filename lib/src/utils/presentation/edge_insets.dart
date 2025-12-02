import 'package:flutter/material.dart';

class FlutterInitialCodeSetupEdgeInsets {
  const FlutterInitialCodeSetupEdgeInsets._();

  //LEFT
  static const LEFT_10 = EdgeInsets.only(left: 10);
  static const LEFT_20 = EdgeInsets.only(left: 20);
  static const LEFT_30 = EdgeInsets.only(left: 30);
  static const LEFT_40 = EdgeInsets.only(left: 40);

  //RIGHT
  static const RIGHT_10 = EdgeInsets.only(right: 10);

  // Horizontal
  static const HORIZONTAL_25 = EdgeInsets.symmetric(horizontal: 25);
  static const HORIZONTAL_20 = EdgeInsets.symmetric(horizontal: 20);

  // Vertical
  static const VERTICAL_10 = EdgeInsets.symmetric(vertical: 10);
  static const VERTICAL_15 = EdgeInsets.symmetric(vertical: 15);
  static const VERTICAL_8 = EdgeInsets.symmetric(vertical: 8);

  //BOTTOM
  static const BOTTOM_50 = EdgeInsets.only(bottom: 50);

  // All
  static const ALL_20 = EdgeInsets.all(20);
  static const ALL_10 = EdgeInsets.all(10);
  static const ALL_6 = EdgeInsets.all(6);

  //constant
  static const TOP_BOTTOM_10 = EdgeInsets.fromLTRB(20, 10, 20, 10);
  static const TOP_BOTTOM_3 = EdgeInsets.fromLTRB(20, 10, 20, 3);
}
