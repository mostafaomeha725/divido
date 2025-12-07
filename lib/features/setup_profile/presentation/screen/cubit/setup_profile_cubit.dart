import 'dart:io';

import 'package:dio/dio.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/setup_profile/data/model/setup_profile_request.dart';
import 'package:divido/features/setup_profile/data/model/setup_profile_response.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/compress_if_needed.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'setup_profile_state.dart';

class SetupProfileCubit extends Cubit<SetupProfileState> {
  SetupProfileCubit(this.networkService) : super(SetupProfileInitial());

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

    try {
      final compressedPerson = await compressIfNeeded(personImage);
      final compressedIdFront = await compressIfNeeded(idFront);
      final compressedIdBack = await compressIfNeeded(idBack);
      final compressedPassport = await compressIfNeeded(passport);

      final request = SetupProfileRequest(
        dateOfBirth: dateOfBirth,
        jobStatus: jobStatus,
        personImage: compressedPerson,
        idFront: compressedIdFront,
        idBack: compressedIdBack,
        passport: compressedPassport,
      );

      final formData = FormData.fromMap(request.toFormData());

      final response = await networkService.uploadFile(
        endPoint: EndPoints.profileSetup,
        formData: formData,
      );

      response.fold(
        (failure) {
          showError(failure.message);
          emit(SetupProfileFailure(message: failure.message));
        },
        (res) {
          final setupProfileResponse = SetupProfileResponse.fromJson(res);

          if (setupProfileResponse.success) {
            emit(SetupProfileSuccess(message: setupProfileResponse.message));
          } else {
            final msg = setupProfileResponse.message.isNotEmpty
                ? setupProfileResponse.message
                : S().errorSharingImageMsg;
            showError(msg);
            emit(SetupProfileFailure(message: msg));
          }
        },
      );
    } catch (e) {
      showError(S().errorSharingImage);
      emit(SetupProfileFailure(message: e.toString()));
    } finally {
      hideLoading();
    }
  }
}
