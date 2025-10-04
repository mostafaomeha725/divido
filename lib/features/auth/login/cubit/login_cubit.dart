import 'package:divido/core/cache/secure_storage.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/auth/login/model/login_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.networkService) : super(LoginInitial());

  final NetworkService networkService;

  Future<void> login(
    String countryCode,
    String phone,
    String password,
  ) async {
    showLoading();

    final response = await networkService.postData(
      endPoint: EndPoints.login,
      data: {
        'country_code': '+$countryCode',
        'phone_number': phone,
        'password': password,
      },
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(LoginFailure(failure.message));
      },
      (response) {
        final loginResponse = LoginResponse.fromJson(response);
        if (loginResponse.success) {
          saveUserToken(loginResponse.data?.token ?? '');
          emit(LoginSuccess());
        } else {
          showError(loginResponse.message);
          emit(LoginFailure(loginResponse.message));
        }
      },
    );
  }

  void saveUserToken(String token) {
    sl<SecureStorage>().write(SecureStorageKeys.userToken, token);
  }
}
