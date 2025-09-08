import 'package:dartz/dartz.dart';

import '../../core/error/failure.dart';
import '../../domain/entities/assets/asset.dart';
import '../../domain/repositories/assets_repository.dart';
import '../data_sources/remote/assets_remote_data_source.dart';
import '../models/asset/filter_assets_model.dart';

class AssetsRepositoryImpl implements AssetsRepository {
  final AssetsRemoteDataSource remoteDataSource;

  AssetsRepositoryImpl(
    {
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, List<Asset>>> getAssetsFromServer(FilterAsset filterAssets) async {
    try {
      var response = await remoteDataSource.getAssetsFromServer(filterAssets);
      return Right(response);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }

}
