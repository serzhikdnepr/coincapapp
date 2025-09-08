import 'package:coincapapp/di/common.dart';
import 'package:coincapapp/di/assets.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.I;

Future<void> init() async {

  await registerCommonDependencies();

  await registerAssetsFeature();
}
