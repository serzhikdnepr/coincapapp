import 'package:coincapapp/configs/app_typography.dart';
import 'package:coincapapp/utils/app_utils.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/assets/asset.dart';

class AssetItemView extends StatelessWidget {
  final Asset asset;

  const AssetItemView({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: asset.bgColor,
              borderRadius: BorderRadius.all(Radius.circular(18)),
            ),
          ),
          SizedBox(width: 16),
          Text("${asset.symbol}", style: AppText.symbolText),
          SizedBox(width: 4),
          Expanded(
            child: Text(
              AppUtils.formatPrice(asset.priceUsd),
              style: AppText.priceText,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
