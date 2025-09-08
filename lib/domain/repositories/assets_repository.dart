import 'package:dartz/dartz.dart';
import '../../core/error/failure.dart';
import '../../data/models/asset/filter_assets_model.dart';
import '../entities/assets/asset.dart';

abstract class AssetsRepository {
  Future<Either<Failure, List<Asset>>> getAssetsFromServer(FilterAsset filterAssets);
}