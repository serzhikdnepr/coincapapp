import 'package:coincapapp/application/config/assets/assets_bloc.dart';
import 'package:coincapapp/data/data_sources/remote/assets_remote_data_source.dart';
import '../data/repositories/assets_repository_impl.dart';
import '../domain/repositories/assets_repository.dart';
import '../domain/usecases/assets/assets_usecase.dart';
import 'di.dart';

Future<void> registerAssetsFeature() async {
  sl.registerFactory(() => AssetsBloc(sl()));

  sl.registerLazySingleton<AssetsRepository>(
    () => AssetsRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AssetsRemoteDataSource>(
        () => AssetsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton(() => AssetsUseCase(sl()));
}
