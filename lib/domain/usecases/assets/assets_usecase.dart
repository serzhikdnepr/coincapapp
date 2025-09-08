import 'package:coincapapp/domain/entities/assets/asset.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../data/models/asset/filter_assets_model.dart';
import '../../repositories/assets_repository.dart';

class AssetsUseCase implements UseCase<List<Asset>, FilterAsset> {
  final AssetsRepository repository;

  AssetsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Asset>>> call(filterAssets) async {
    return await repository.getAssetsFromServer(filterAssets);
  }
}
