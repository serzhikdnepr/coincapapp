import 'package:flutter/widgets.dart';

import 'package:flutter/material.dart';

class UI {
  static late MediaQueryData _mediaQueryData;


  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
  }

  static double get width => _mediaQueryData.size.width;
  static double get height => _mediaQueryData.size.height;


  static EdgeInsets get padding => _mediaQueryData.padding;

  static EdgeInsets get viewPadding => _mediaQueryData.viewPadding;
  static EdgeInsets get viewInsets => _mediaQueryData.viewInsets;

  static double get safeAreaHorizontal => padding.left + padding.right;
  static double get safeAreaVertical => padding.top + padding.bottom;

  static double get safeWidth => width - safeAreaHorizontal;
  static double get safeHeight => height - safeAreaVertical;
}