import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/home/presentation/data/model/property_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'property_state.dart';

class PropertyCubit extends Cubit<PropertyState> {
  PropertyCubit(this.networkService) : super(PropertyInitial());

  final NetworkService networkService;

  Future<void> getProperties() async {
    emit(PropertyLoading());
    showLoading();

    final response = await networkService.getData(
      endPoint: EndPoints.homeProperties,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(PropertyFailure(failure.message));
      },
      (response) {
        final propertyResponse = PropertyResponse.fromJson(response);
        if (propertyResponse.success) {
          emit(
            PropertySuccess(propertyResponse.data.values.toList()),
          );
        } else {
          showError(propertyResponse.message);
          emit(PropertyFailure(propertyResponse.message));
        }
      },
    );
  }
}
