import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/home/presentation/data/model/property_response.dart';
import 'package:divido/features/profile/data/model/saved_properties_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this.networkService) : super(FavoritesInitial());

  final NetworkService networkService;

  Future<void> getSavedProperties() async {
    emit(FavoritesLoading());
    showLoading();

    final response = await networkService.getData(
      endPoint: EndPoints.savedProperties,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(FavoritesFailure(failure.message));
      },
      (response) {
        final savedPropertiesResponse = SavedPropertiesResponse.fromJson(
          response,
        );
        if (savedPropertiesResponse.success) {
          emit(FavoritesSuccess(savedPropertiesResponse.data.items));
        } else {
          showError(savedPropertiesResponse.message);
          emit(FavoritesFailure(savedPropertiesResponse.message));
        }
      },
    );
  }
}
