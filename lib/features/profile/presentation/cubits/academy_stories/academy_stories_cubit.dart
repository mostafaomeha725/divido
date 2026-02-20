import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/profile/data/model/academy_stories_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'academy_stories_state.dart';

class AcademyStoriesCubit extends Cubit<AcademyStoriesState> {
  AcademyStoriesCubit(this._networkService) : super(AcademyStoriesInitial());

  final NetworkService _networkService;

  Future<void> fetchAcademyStories() async {
    emit(AcademyStoriesLoading());
    showLoading();

    final response =
        await _networkService.getData(endPoint: EndPoints.academyStories);

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(AcademyStoriesFailure(message: failure.message));
      },
      (json) {
        final academyStoriesResponse =
            AcademyStoriesResponse.fromJson(json);
        if (academyStoriesResponse.success &&
            academyStoriesResponse.data != null) {
          emit(AcademyStoriesSuccess(
              items: academyStoriesResponse.data!.items));
        } else {
          showError(academyStoriesResponse.message);
          emit(AcademyStoriesFailure(message: academyStoriesResponse.message));
        }
      },
    );
  }
}
