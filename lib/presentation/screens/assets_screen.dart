import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/config/assets/assets_bloc.dart';
import '../../core/constant/colors.dart';
import '../../domain/entities/assets/asset.dart';
import '../../generated/l10n.dart';
import '../widgets/asset_item_view.dart';

class AssetsListScreen extends StatefulWidget {
  const AssetsListScreen({super.key});

  @override
  State<AssetsListScreen> createState() => _AssetsListState();
}

class _AssetsListState extends State<AssetsListScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    context.read<AssetsBloc>().add(LoadAssets());
    _scrollController = ScrollController()..addListener(_onScroll);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (currentScroll == maxScroll) {
      context.read<AssetsBloc>().add(LoadMoreAssets());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      body: SafeArea(
        child: BlocConsumer<AssetsBloc, AssetsState>(
          listener: (context, state) {
            if (state is AssetsFail) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Ошибка загрузки данных')));
            }
          },
          builder: (context, state) {
            if (state is AssetLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is AssetLoaded || state is AssetLoadingMore) {
              List<Asset> assets = [];
              bool isLastPage = true;

              if (state is AssetLoaded) {
                assets = state.assets;
                isLastPage = state.isLastPage;
              } else if (state is AssetLoadingMore) {
                assets = state.previousAssets;
                isLastPage = false;
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<AssetsBloc>().add(RefreshAssets());
                },
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  controller: _scrollController,
                  itemCount: assets.length + (isLastPage ? 0 : 1),
                  itemBuilder: (context, index) {
                    if (index < assets.length) {
                      final asset = assets[index];
                      return AssetItemView(asset: asset);
                    }
                    if (!isLastPage) {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              );
            }

            if (state is AssetsFail) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(S.of(context).dataUploadError),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<AssetsBloc>().add(LoadAssets());
                      },
                      child: Text(S.of(context).repeat),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
