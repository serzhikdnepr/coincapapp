part of 'assets_bloc.dart';

@immutable
sealed class AssetsEvent {}

class LoadAssets extends AssetsEvent {}

class LoadMoreAssets extends AssetsEvent {}

class RefreshAssets extends AssetsEvent {}
