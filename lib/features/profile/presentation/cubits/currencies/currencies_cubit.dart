import 'package:divido/core/currency/currency_cubit.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/profile/data/model/currencies_response.dart';
import 'package:divido/features/profile/data/repository/currencies_repository.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show Cubit;

part 'currencies_state.dart';

class CurrenciesCubit extends Cubit<CurrenciesState> {
  CurrenciesCubit(this._repository) : super(CurrenciesInitial());

  final CurrenciesRepository _repository;

  Future<void> setCurrency(int currencyId) async {
    showLoading();

    final result = await _repository.setCurrency(currencyId);

    hideLoading();

    result.fold(
      (failure) {
        showError(failure.message);
        emit(CurrenciesFailure(failure.message));
      },
      (response) {
        if (response.success) {
          sl<CurrencyNotifier>().changeCurrency(
            response.data.currencyCode,
          );
          showSuccess(response.message);
          emit(SetCurrencySuccess(response.data.currencyCode));
        } else {
          showError(response.message);
          emit(CurrenciesFailure(response.message));
        }
      },
    );
  }

  Future<void> getCurrencies() async {
    emit(CurrenciesLoading());
    showLoading();

    final result = await _repository.getCurrencies();

    hideLoading();

    result.fold(
      (failure) {
        showError(failure.message);
        emit(CurrenciesFailure(failure.message));
      },
      (response) {
        if (response.success && response.data.isNotEmpty) {
          emit(CurrenciesSuccess(response.data));
        } else {
          showError(response.message);
          emit(CurrenciesFailure(response.message));
        }
      },
    );
  }
}
