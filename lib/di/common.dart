import '../core/constant/api.dart';
import '../core/network/app_http_manager.dart';
import 'di.dart';

Future<void> registerCommonDependencies() async {
  sl.registerLazySingleton<AppHttpManager>(
    () => AppHttpManager(baseUrl: baseUrl),
  );
}
