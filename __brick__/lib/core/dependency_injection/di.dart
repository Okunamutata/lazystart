import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:{{name.snakeCase()}}/core/apis/lazy_fruit_api.dart';
import 'package:{{name.snakeCase()}}/core/database/database.dart';
import 'package:{{name.snakeCase()}}/packages/http_client/http_client.dart';
import 'package:{{name.snakeCase()}}/packages/patterns/locator/locator.dart';
import 'package:{{name.snakeCase()}}/packages/platform/platform_info.dart';
import 'package:package_info_plus/package_info_plus.dart';

///region Locator
/// The global service locator — the single source of truth for all singletons.
///
/// Access registered services anywhere with `serviceLocator<MyType>()`.
///
/// {@category Core}
final Locator serviceLocator = Locator.instance;

/// Initialises all core services and registers them with [serviceLocator].
///
/// Call once from `main()` before [runApp]. Add feature-specific registrations
/// in separate `init<Feature>Services()` functions to keep this readable.
///
/// {@category Core}
Future<void> init({required String apiBaseUrl}) async {
  final PackageInfo appInfo = await PackageInfo.fromPlatform();

  final PlatformInfo platformInfo = await PlatformInfo.init(
    appVersion: appInfo.version,
    appBuildNumber: appInfo.buildNumber,
    packageName: appInfo.packageName,
  );
  serviceLocator.registerSingleton<PlatformInfo>(platformInfo);

  final {{name.pascalCase()}}HttpClient httpClient = {{name.pascalCase()}}HttpClient(
    appVersion: platformInfo.appVersion,
    appBuildNumber: platformInfo.appBuildNumber,
    isEmulator: platformInfo.isEmulator,
  );
  serviceLocator.registerSingleton<{{name.pascalCase()}}HttpClient>(httpClient);

  final Database database = Database.serviceFactory(secureStorage: const FlutterSecureStorage());
  await database.init();
  serviceLocator.registerSingleton<Database>(database);

  final {{name.pascalCase()}}ServerClient api = {{name.pascalCase()}}ServerClient(
    baseUrl: apiBaseUrl,
    httpClient: httpClient,
    appVersion: platformInfo.appVersion,
    appBuildNumber: platformInfo.appBuildNumber,
    deviceOS: platformInfo.deviceType.name,
  );
  serviceLocator.registerSingleton<{{name.pascalCase()}}ServerClient>(api);
}

///endregion

///region On Login
/// Call after a successful login to wire the auth token into API clients.
void onAuthTokenReceived(String token) {
  serviceLocator<{{name.pascalCase()}}ServerClient>().setAuthToken(token);
}

///endregion

///region On Logout
/// Call on logout to clear disposable singletons and wipe auth state.
void onLogout() {
  serviceLocator<{{name.pascalCase()}}ServerClient>().setAuthToken(null);
  serviceLocator.disposeAllDisposables();
}

///endregion
