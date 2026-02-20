import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/profile/data/model/divido_voices_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'divido_voice_state.dart';

class DividoVoiceCubit extends Cubit<DividoVoiceState> {
  DividoVoiceCubit(this._networkService) : super(DividoVoiceInitial());

  final NetworkService _networkService;

  Future<void> fetchDividoVoices() async {
    emit(DividoVoiceLoading());
    showLoading();

    final response =
        await _networkService.getData(endPoint: EndPoints.dividoVoices);

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(DividoVoiceFailure(message: failure.message));
      },
      (json) {
        final dividoVoicesResponse = DividoVoicesResponse.fromJson(json);
        if (dividoVoicesResponse.success && dividoVoicesResponse.data != null) {
          emit(DividoVoiceSuccess(data: dividoVoicesResponse.data!));
        } else {
          showError(dividoVoicesResponse.message);
          emit(DividoVoiceFailure(message: dividoVoicesResponse.message));
        }
      },
    );
  }
}
