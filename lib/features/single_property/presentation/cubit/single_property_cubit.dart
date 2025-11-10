import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/single_property/data/repository/single_property_repository.dart';
import 'package:divido/features/single_property/data/models/funding_timeline_response.dart';
import 'package:divido/features/single_property/data/models/single_property_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'single_property_state.dart';

class SinglePropertyCubit extends Cubit<SinglePropertyState> {
  final SinglePropertyRepository repository;

  SinglePropertyCubit(this.repository)
    : super(SinglePropertyInitial());

  Future<void> getSingleProperty(String propertyId) async {
    emit(SinglePropertyLoading());
    showLoading();

    final result = await repository.getSingleProperty(propertyId);

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(
          SinglePropertySuccess(property: result.getRight()!.data!),
        );
      } else {
        final errorMessage =
            result.getRight()?.message ?? 'An error occurred';
        showError(errorMessage);
        emit(SinglePropertyFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(SinglePropertyFailure(message: errorMessage));
    }
  }

  Future<void> getFundingTimeline(String propertyId) async {
    emit(FundingTimelineLoading());
    showLoading();

    final result = await repository.getFundingTimeline(propertyId);

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data.isNotEmpty == true) {
        emit(
          FundingTimelineSuccess(
            events: result.getRight()!.eventsList,
          ),
        );
      } else {
        final errorMessage =
            result.getRight()?.message ?? 'An error occurred';
        showError(errorMessage);
        emit(FundingTimelineFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(FundingTimelineFailure(message: errorMessage));
    }
  }
}
