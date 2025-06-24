import 'package:dio/dio.dart';
import '/core/cache/preferences_storage.dart';
import '/core/cache/secure_storage.dart';
import '/core/di/services_locator.dart';
import '/core/utils/safe_print.dart';

class AuthorizationInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.headers['Accept-Language'] !=
        sl<PreferencesStorage>().getCurrentLanguage()) {
      options.headers['Accept-Language'] = sl<PreferencesStorage>()
          .getCurrentLanguage();
    }

    final token = await sl<SecureStorage>().read(SecureStorageKeys.userToken);

    if (options.headers['Authorization'] != "Bearer $token") {
      options.headers['Authorization'] = "Bearer $token";
    }

    // bool shouldExcludeToken = options.path.contains("wc");
    // final token = sl<CacheHelper>().getToken();
    // if (token != null && !shouldExcludeToken) {
    //   log(token.toString(), name: 'TOKEN');
    //   options.headers['Authorization'] = 'Bearer $token';
    // }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
    safePrint('response.statusCode ${response.statusCode}');
    if (response.statusCode == 401) {
      // TODO
      // navigatorKey?.currentState?.context.go(RoutePaths.splashScreen);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle errors
    if (err.response?.statusCode == 401) {
      // Handle 401 Unauthorized error
      safePrint("Unauthenticated. Redirecting to login...");
      // Perform actions like redirecting to login page or refreshing token
      // Example: AuthService.logout();
      // TODO
      // sl<HiveHelper>().clearUserData();
      // navigatorKey?.currentState?.context.read<BottomNavigationCubit>().updateIndex(0);
      //       navigatorKey?.currentState?.context.go(RoutePaths.splashScreen);
    } else {
      // Handle other errors
      safePrint("DioError: ${err.message}");
    }
    handler.next(err);
  }
}
