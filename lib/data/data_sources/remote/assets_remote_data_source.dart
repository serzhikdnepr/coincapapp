import '../../../core/network/app_http_manager.dart';
import '../../../domain/entities/assets/asset.dart';
import '../../models/asset/asset_response_model.dart';
import '../../models/asset/filter_assets_model.dart';

abstract class AssetsRemoteDataSource {

  Future<List<Asset>> getAssetsFromServer(FilterAsset filterAssets);
}

class AssetsRemoteDataSourceImpl implements AssetsRemoteDataSource {
  AppHttpManager client;

  AssetsRemoteDataSourceImpl(this.client);


  @override
  Future<List<Asset>> getAssetsFromServer(FilterAsset filterAssets) async {
    final response = await client.get(url: "/assets", query: filterAssets.toQueryParameters());
    return AssetResponseModel.fromJson(response.data).data;
  }


}
