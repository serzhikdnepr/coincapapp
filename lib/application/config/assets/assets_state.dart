part of 'assets_bloc.dart';

@immutable
sealed class AssetsState {}

final class AssetsInitial extends AssetsState {}

class AssetsFail extends AssetsState {
  final Failure failure;

  AssetsFail(this.failure);
}

class AssetInitial extends AssetsState {}

class AssetLoading extends AssetsState {}

class AssetLoaded extends AssetsState {
  final List<Asset> assets;
  final bool isLastPage;

  AssetLoaded(this.assets, {this.isLastPage = false});
}

class AssetLoadingMore extends AssetsState {
  final List<Asset> previousAssets;

  AssetLoadingMore(this.previousAssets);
}

class AssetRefreshing extends AssetsState {
  final List<Asset> previousAssets;

  AssetRefreshing(this.previousAssets);
}

