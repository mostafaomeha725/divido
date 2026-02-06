import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/investment/data/model/calculator_with_net_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'calculator_with_net_state.dart';

class CalculatorWithNetCubit extends Cubit<CalculatorWithNetState> {
  CalculatorWithNetCubit(this._networkService) : super(CalculatorWithNetInitial());

  final NetworkService _networkService;

  Future<void> calculate({
    required int propertyId,
    required int amount,
    required int years,
    required num netYieldPercentAnnual,
  }) async {
    emit(CalculatorWithNetLoading());
    showLoading();

    final response = await _networkService.postData(
      endPoint: '${EndPoints.propertyCalculator}/$propertyId/calculator-with-net',
      data: {
        'amount': amount,
        'years': years,
        'net_yield_percent_annual': netYieldPercentAnnual,
      },
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(CalculatorWithNetFailure(failure.message));
      },
      (raw) {
        final res = CalculatorWithNetResponse.fromJson(
          Map<String, dynamic>.from(raw as Map),
        );
        if (res.success && res.data != null) {
          emit(CalculatorWithNetSuccess(res.data!));
        } else {
          final msg =
              res.message.isNotEmpty ? res.message : 'Failed to load calculator';
          showError(msg);
          emit(CalculatorWithNetFailure(msg));
        }
      },
    );
  }
}
