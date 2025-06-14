import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/core/cache/preferences_storage.dart';
import '/core/cache/secure_storage.dart';
import '/core/network/network_service.dart';

final sl = GetIt.instance;

class ServicesLocator {
  Future<void> init() async {
    /// Storage
    _initFlutterSecureStorage();

    await _initSharedPreferencesStorage();

    /// DioService
    _initDioService();

    /// AppLayout
    // _initAppLayout();

    /// Home
    // _initHome();

    /// login
    // _initLogin();

  }

  Future<void> _initSharedPreferencesStorage() async {
    final sharedPreferences =
        await SharedPreferences.getInstance();
    sl.registerLazySingleton(
      () => PreferencesStorage(sharedPreferences),
    );
  }

  void _initFlutterSecureStorage() {
    final secureStorage = FlutterSecureStorage();
    sl.registerLazySingleton(
      () => SecureStorage(secureStorage),
    );
  }
}

void _initDioService() {
  sl.registerLazySingleton(() => NetworkService(Dio()));
}

// void _initAppLayout() {
//   // Cubit
//   sl.registerLazySingleton(() => MainCubit());
// }

// void _initLogin() {
//   sl.registerLazySingleton<LoginRemoteDataSource>(
//     () => LoginRemoteDataSourceImp(sl()),
//   );
//   sl.registerLazySingleton<LoginLocalDataSource>(
//     () => LoginLocalDataSourceImp(sl()),
//   );
//   sl.registerLazySingleton<LoginRepo>(
//     () => LoginRepoImp(
//       loginLocalDataSource: sl(),
//       loginDataSource: sl(),
//     ),
//   );
//   sl.registerLazySingleton<LoginUseCase>(
//     () => LoginUseCase(loginBaseRepo: sl()),
//   );
//   sl.registerLazySingleton<LoginCubit>(
//     () => LoginCubit(sl()),
//   );
// }

