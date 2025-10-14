import 'package:divido/core/cache/secure_storage.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/auth/otp/model/resend_otp_request.dart';
import 'package:divido/features/auth/otp/model/resend_otp_response.dart';
import 'package:divido/features/auth/otp/model/verify_otp_request.dart';
import 'package:divido/features/auth/otp/model/verify_otp_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit(this.networkService) : super(VerifyOtpInitial());

  final NetworkService networkService;

  Future<void> verifyOtp({
    required String phoneNumber,
    required String code,
    required String otpType,
  }) async {
    emit(VerifyOtpLoading());
    showLoading();

    final request = VerifyOtpRequest(
      phoneNumber: phoneNumber,
      code: code,
      otpType: otpType,
    );

    final response = await networkService.postData(
      endPoint: EndPoints.verifyOtp,
      data: request.toJson(),
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(VerifyOtpFailure(failure.message));
      },
      (response) {
        final verifyOtpResponse = VerifyOtpResponse.fromJson(
          response,
        );
        if (verifyOtpResponse.success &&
            verifyOtpResponse.data?.verified == true) {
          emit(
            VerifyOtpSuccess(
              message: verifyOtpResponse.message,
              token: otpType == 'register'
                  ? verifyOtpResponse.data!.token
                  : verifyOtpResponse.data!.resetToken,
            ),
          );
        } else {
          showError(verifyOtpResponse.message);
          emit(VerifyOtpFailure(verifyOtpResponse.message));
        }
      },
    );
  }

  void saveUserToken(String token) {
    sl<SecureStorage>().write(SecureStorageKeys.userToken, token);
  }

  void resendOtp({
    required String countryCode,
    required String phoneNumber,
  }) async {
    emit(ResendOtpLoading());
    showLoading();

    final request = ResendOtpRequest(
      countryCode: '+$countryCode',
      phoneNumber: phoneNumber,
    );

    final response = await networkService.postData(
      endPoint: EndPoints.resendOtp,
      data: request.toJson(),
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(ResendOtpFailure(failure.message));
      },
      (response) {
        final resendOtpResponse = ResendOtpResponse.fromJson(
          response,
        );
        if (resendOtpResponse.success &&
            resendOtpResponse.data?.otpSent == true) {
          showSuccess(resendOtpResponse.message);
          emit(
            ResendOtpSuccess(
              message: resendOtpResponse.message,
              expiresIn: resendOtpResponse.data!.expiresIn,
            ),
          );
        } else {
          showError(resendOtpResponse.message);
          emit(ResendOtpFailure(resendOtpResponse.message));
        }
      },
    );
  }
}
