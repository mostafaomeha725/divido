import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/referral/data/model/referral_stats_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'referral_stats_state.dart';

class ReferralStatsCubit extends Cubit<ReferralStatsState> {
  ReferralStatsCubit(this._networkService) : super(ReferralStatsInitial());

  final NetworkService _networkService;

  Future<void> getReferralStats() async {
    emit(ReferralStatsLoading());
    showLoading();

    final response = await _networkService.getData(
      endPoint: EndPoints.referralStats,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(ReferralStatsFailure(failure.message));
      },
      (response) {
        final referralResponse = ReferralStatsResponse.fromJson(response);
        if (referralResponse.success && referralResponse.data != null) {
          emit(ReferralStatsSuccess(referralResponse.data!));
        } else {
          showError(referralResponse.message);
          emit(ReferralStatsFailure(referralResponse.message));
        }
      },
    );
  }
}
