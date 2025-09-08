import 'dart:math';
import 'dart:ui';

import 'package:intl/intl.dart';


class AppUtils {
  static bool isFastDoubleClick() {
    var lastClickTime = 0;
    var time0 = 800;
    var time = DateTime.now().millisecondsSinceEpoch;
    if (time - lastClickTime < time0) {
      return true;
    }
    lastClickTime = time;
    return false;
  }
  static String formatPrice(String? priceUsd) {
    if (priceUsd == null) return '—';
    try {
      final value = num.parse(priceUsd);
      final formatter = NumberFormat.currency(
        locale: 'en_US',
        symbol: '\$',
        decimalDigits: 2,
      );
      return formatter.format(value);
    } catch(e) {
      print(e.toString());
      return 'error_formate';
    }
  }


  static Color generateRandomColor() {
    final random = Random();
    final int colorValue = random.nextInt(16777216);
    final int red = (colorValue >> 16) & 0xFF;
    final int green = (colorValue >> 8) & 0xFF;
    final int blue = colorValue & 0xFF;

    return Color.fromRGBO(red, green, blue, 1.0);
  }
}


