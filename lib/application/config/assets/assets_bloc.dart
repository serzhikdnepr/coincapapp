import 'package:bloc/bloc.dart';
import 'package:coincapapp/data/models/asset/filter_assets_model.dart';
import 'package:meta/meta.dart';

import '../../../core/error/failure.dart';
import '../../../domain/entities/assets/asset.dart';
import '../../../domain/usecases/assets/assets_usecase.dart';

part 'assets_event.dart';

part 'assets_state.dart';

class AssetsBloc extends Bloc<AssetsEvent, AssetsState> {
  final AssetsUseCase _assetsUseCase;

  AssetsBloc(this._assetsUseCase) : super(AssetsInitial()) {
    on<LoadAssets>(_onLoadAssets);
    on<LoadMoreAssets>(_onLoadMoreAssets);
    on<RefreshAssets>(_onRefreshAssets);
  }

  static const int pageSize = 15;
  int currentOffset = 0;
  bool isLastPage = false;

  Future<void> _onLoadAssets(
    LoadAssets event,
    Emitter<AssetsState> emit,
  ) async {
    emit(AssetLoading());
    currentOffset = 0;
    final params = FilterAsset(limit: pageSize, offset: currentOffset);
    final result = await _assetsUseCase(params);
    result.fold((failure) => emit(AssetsFail(failure)), (assets) {
      isLastPage = assets.length < pageSize;
      return emit(AssetLoaded(assets, isLastPage: isLastPage));
    });
  }

  Future<void> _onLoadMoreAssets(
      LoadMoreAssets event,
      Emitter<AssetsState> emit,
      ) async {
    // Предотвращаем множественные запросы
    if (isLastPage || state is AssetLoadingMore || state is AssetLoading) {
      return;
    }

    final currentState = state;
    if (currentState is! AssetLoaded) return;

    final currentAssets = currentState.assets;
    emit(AssetLoadingMore(currentAssets));

    currentOffset += pageSize;
    final params = FilterAsset(limit: pageSize, offset: currentOffset);
    final result = await _assetsUseCase(params);

    result.fold(
          (failure) {
        // Возвращаем предыдущее состояние при ошибке
        currentOffset -= pageSize;
        emit(AssetLoaded(currentAssets, isLastPage: isLastPage));
        emit(AssetsFail(failure));
      },
          (moreAssets) {
        isLastPage = moreAssets.length < pageSize;
        final updatedAssets = [...currentAssets, ...moreAssets];
        emit(AssetLoaded(updatedAssets, isLastPage: isLastPage));
      },
    );
  }

  Future<void> _onRefreshAssets(
      RefreshAssets event,
      Emitter<AssetsState> emit,
      ) async {
    final currentState = state;
    List<Asset> previousAssets = [];

    if (currentState is AssetLoaded) {
      previousAssets = currentState.assets;
      emit(AssetRefreshing(previousAssets));
    }

    currentOffset = 0;
    isLastPage = false;

    final params = FilterAsset(limit: pageSize, offset: currentOffset);
    final result = await _assetsUseCase(params);

    result.fold(
          (failure) {
        // Возвращаем предыдущие данные при ошибке обновления
        if (previousAssets.isNotEmpty) {
          emit(AssetLoaded(previousAssets, isLastPage: isLastPage));
        }
        emit(AssetsFail(failure));
      },
          (refreshedAssets) {
        isLastPage = refreshedAssets.length < pageSize;
        emit(AssetLoaded(refreshedAssets, isLastPage: isLastPage));
      },
    );
  }
}