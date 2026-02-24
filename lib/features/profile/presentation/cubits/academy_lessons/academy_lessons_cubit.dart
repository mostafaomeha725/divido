import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/profile/data/model/academy_lessons_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'academy_lessons_state.dart';

class AcademyLessonsCubit extends Cubit<AcademyLessonsState> {
  AcademyLessonsCubit(this._networkService)
    : super(AcademyLessonsInitial());

  final NetworkService _networkService;

  Future<void> fetchLessons() async {
    emit(AcademyLessonsLoading());
    showLoading();

    final response = await _networkService.getData(
      endPoint: EndPoints.academyLessons,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(AcademyLessonsFailure(message: failure.message));
      },
      (json) {
        final lessonsResponse = AcademyLessonsResponse.fromJson(json);
        if (lessonsResponse.success && lessonsResponse.data != null) {
          final data = lessonsResponse.data!;
          emit(
            AcademyLessonsSuccess(
              items: data.items,
              completedCount: data.completedCount,
              totalCount: data.totalCount,
            ),
          );
        } else {
          showError(lessonsResponse.message);
          emit(
            AcademyLessonsFailure(message: lessonsResponse.message),
          );
        }
      },
    );
  }

  Future<void> completeLesson(String lessonId) async {
    showLoading();

    final response = await _networkService.postData(
      endPoint: EndPoints.academyLessonComplete(lessonId),
      data: null,
    );

    hideLoading();

    response.fold((failure) => showError(failure.message), (json) {
      final success = json['success'] == true;
      if (success) {
        fetchLessons();
      } else {
        showError(
          json['message']?.toString() ?? 'Failed to complete lesson',
        );
      }
    });
  }
}
