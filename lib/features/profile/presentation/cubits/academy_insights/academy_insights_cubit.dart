import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/profile/data/model/academy_insights_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'academy_insights_state.dart';

class AcademyInsightsCubit extends Cubit<AcademyInsightsState> {
  AcademyInsightsCubit(this._networkService)
      : super(AcademyInsightsInitial());

  final NetworkService _networkService;

  Future<void> fetchInsights() async {
    emit(AcademyInsightsLoading());
    showLoading();

    final response = await _networkService.getData(
      endPoint: EndPoints.academyInsights,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(AcademyInsightsFailure(message: failure.message));
      },
      (json) {
        final insightsResponse = AcademyInsightsResponse.fromJson(json);
        if (insightsResponse.success && insightsResponse.data != null) {
          final data = insightsResponse.data!;
          emit(
            AcademyInsightsSuccess(
              featured: data.featured,
              items: data.items,
            ),
          );
        } else {
          showError(insightsResponse.message);
          emit(
            AcademyInsightsFailure(message: insightsResponse.message),
          );
        }
      },
    );
  }
}
