import 'asset_model.dart';

class AssetResponseModel {
  final int? timestamp;
  final List<AssetModel> data;

  AssetResponseModel({
    this.timestamp,
    required this.data,
  });

  factory AssetResponseModel.fromJson(Map<String, dynamic> json) => AssetResponseModel(
    timestamp: json["timestamp"],
    data: List<AssetModel>.from(
      json["data"].map((x) => AssetModel.fromJson(x)),
    ),
  );
}
