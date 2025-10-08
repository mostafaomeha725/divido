import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/auth/forget_password/model/forgot_password_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this.networkService)
    : super(ForgotPasswordInitial());

  final NetworkService networkService;

  Future<void> forgotPassword(
    String countryCode,
    String phoneNumber,
  ) async {
    showLoading();

    final response = await networkService.postData(
      endPoint: EndPoints.forgotPassword,
      data: {
        'country_code': '+$countryCode',
        'phone_number': phoneNumber,
      },
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(ForgotPasswordFailure(failure.message));
      },
      (response) {
        final forgotPasswordResponse =
            ForgotPasswordResponse.fromJson(response);
        if (forgotPasswordResponse.success) {
          showSuccess(forgotPasswordResponse.message);
          emit(
            ForgotPasswordSuccess(
              forgotPasswordResponse.data?.resetToken ?? '',
            ),
          );
        } else {
          showError(forgotPasswordResponse.message);
          emit(ForgotPasswordFailure(forgotPasswordResponse.message));
        }
      },
    );
  }
}
