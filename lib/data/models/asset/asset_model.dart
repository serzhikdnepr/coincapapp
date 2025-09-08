import 'dart:convert';

import '../../../domain/entities/assets/asset.dart';

AssetModel assetModelFromJson(String str) => AssetModel.fromJson(json.decode(str));
String assetModelToJson(AssetModel data) => json.encode(data.toJson());

class AssetModel extends Asset {
   AssetModel({
    super.id,
    super.rank,
    super.symbol,
    super.name,
    super.supply,
    super.maxSupply,
    super.marketCapUsd,
    super.volumeUsd24Hr,
    super.priceUsd,
    super.changePercent24Hr,
    super.vwap24Hr,
    super.explorer,
  });

  factory AssetModel.fromJson(Map<String, dynamic> json) => AssetModel(
    id: json["id"],
    rank: json["rank"],
    symbol: json["symbol"],
    name: json["name"],
    supply: json["supply"],
    maxSupply: json["maxSupply"],
    marketCapUsd: json["marketCapUsd"],
    volumeUsd24Hr: json["volumeUsd24Hr"],
    priceUsd: json["priceUsd"],
    changePercent24Hr: json["changePercent24Hr"],
    vwap24Hr: json["vwap24Hr"],
    explorer: json["explorer"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rank": rank,
    "symbol": symbol,
    "name": name,
    "supply": supply,
    "maxSupply": maxSupply,
    "marketCapUsd": marketCapUsd,
    "volumeUsd24Hr": volumeUsd24Hr,
    "priceUsd": priceUsd,
    "changePercent24Hr": changePercent24Hr,
    "vwap24Hr": vwap24Hr,
    "explorer": explorer,
  };
}
