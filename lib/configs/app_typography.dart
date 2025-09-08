import 'package:coincapapp/core/constant/colors.dart';
import 'package:flutter/material.dart';

class AppText {
  static final TextStyle baseStyle = TextStyle(fontFamily: "SFPro");

  static final TextStyle symbolText = baseStyle.copyWith(
      fontSize: 17,
      height: 1.4,
      color: AppColors.colorText,
      fontWeight: FontWeight.w600);

  static final TextStyle priceText = baseStyle.copyWith(
      fontSize: 17,
      height: 1.4,
      color: AppColors.colorText,
      fontWeight: FontWeight.w600);
}
