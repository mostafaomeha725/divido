import 'dart:io';

import 'package:dio/dio.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/setup_profile/data/model/setup_profile_request.dart';
import 'package:divido/features/setup_profile/data/model/setup_profile_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'setup_profile_state.dart';

class SetupProfileCubit extends Cubit<SetupProfileState> {
  SetupProfileCubit(this.networkService)
    : super(SetupProfileInitial());

  final NetworkService networkService;

  Future<void> setupProfile({
    required String dateOfBirth,
    required String jobStatus,
    File? personImage,
    File? idFront,
    File? idBack,
    File? passport,
  }) async {
    emit(SetupProfileLoading());
    showLoading();

    final request = SetupProfileRequest(
      dateOfBirth: dateOfBirth,
      jobStatus: jobStatus,
      personImage: personImage,
      idFront: idFront,
      idBack: idBack,
      passport: passport,
    );

    // Create FormData for file upload
    final formData = FormData.fromMap(request.toFormData());

    final response = await networkService.uploadFile(
      endPoint: EndPoints.profileSetup,
      formData: formData,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(SetupProfileFailure(message: failure.message));
      },
      (response) {
        final setupProfileResponse = SetupProfileResponse.fromJson(
          response,
        );
        if (setupProfileResponse.success) {
          // showSuccess(setupProfileResponse.message);

          emit(
            SetupProfileSuccess(
              message: setupProfileResponse.message,
            ),
          );
        } else {
          showError(setupProfileResponse.message);
          emit(
            SetupProfileFailure(
              message: setupProfileResponse.message,
            ),
          );
        }
      },
    );
  }
}
