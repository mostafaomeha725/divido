import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/auth/reset_password/model/reset_password_request.dart';
import 'package:divido/features/auth/reset_password/model/reset_password_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.networkService)
    : super(ResetPasswordInitial());

  final NetworkService networkService;

  Future<void> resetPassword({
    required String resetToken,
    required String newPassword,
  }) async {
    emit(ResetPasswordLoading());
    showLoading();

    final request = ResetPasswordRequest(
      resetToken: resetToken,
      newPassword: newPassword,
    );

    final response = await networkService.postData(
      endPoint: EndPoints.resetPassword,
      data: request.toJson(),
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(ResetPasswordFailure(failure.message));
      },
      (response) {
        final resetPasswordResponse = ResetPasswordResponse.fromJson(
          response,
        );
        if (resetPasswordResponse.success &&
            resetPasswordResponse.data?.passwordChanged == true) {
          emit(ResetPasswordSuccess(resetPasswordResponse.message));
        } else {
          showError(resetPasswordResponse.message);
          emit(ResetPasswordFailure(resetPasswordResponse.message));
        }
      },
    );
  }
}
