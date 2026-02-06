import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/investment/data/model/available_properties_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'available_properties_state.dart';

class AvailablePropertiesCubit extends Cubit<AvailablePropertiesState> {
  AvailablePropertiesCubit(this._networkService)
      : super(AvailablePropertiesInitial());

  final NetworkService _networkService;

  static const int _perPage = 10;

  Future<void> loadAvailableProperties({int page = 1}) async {
    emit(AvailablePropertiesLoading());
    showLoading();

    final response = await _networkService.getData(
      endPoint: EndPoints.availableProperties,
      queryParameters: {'per_page': _perPage, 'page': page},
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(AvailablePropertiesFailure(failure.message));
      },
      (raw) {
        final res = AvailablePropertiesResponse.fromJson(
          Map<String, dynamic>.from(raw as Map),
        );
        if (res.success) {
          final list = res.propertiesList;
          final meta = res.meta ??
              AvailablePropertiesMeta(
                currentPage: page,
                perPage: _perPage,
                total: list.length,
                lastPage: 1,
              );
          emit(AvailablePropertiesSuccess(list, meta, pendingCount: 0));
        } else {
          showError(res.message);
          emit(AvailablePropertiesFailure(res.message));
        }
      },
    );
  }

  /// Call when you have a pending-properties endpoint; updates tab count.
  void updatePendingCount(int count) {
    final s = this.state;
    if (s is AvailablePropertiesSuccess) {
      emit(AvailablePropertiesSuccess(s.properties, s.meta, pendingCount: count));
    }
  }
}
