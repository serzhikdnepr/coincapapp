import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showError(String message, {Color? textColor}) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      textColor: Colors.white,
      timeInSecForIosWeb: 5,
      backgroundColor: Colors.red,
      fontSize: 14);
}

void showInfo(String message, {Color? textColor}) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      textColor: Colors.white,
      timeInSecForIosWeb: 5,
      backgroundColor: Colors.green,
      fontSize: 16);
}
