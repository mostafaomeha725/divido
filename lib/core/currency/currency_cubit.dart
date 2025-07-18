import 'package:flutter_bloc/flutter_bloc.dart';
import '/core/cache/preferences_storage.dart';
import '/core/cache/preferences_storage_keys.dart';
import '/core/di/services_locator.dart';
import 'currency_state.dart';

class CurrencyCubit extends Cubit<CurrencyState> {
  CurrencyCubit() : super(CurrencyInitial());

  Future<void> changeCurrency(String currencyCode) async {
    await sl<PreferencesStorage>().putString(
      key: PreferencesKeys.currentCurrency,
      value: currencyCode,
    );
    emit(UpdateCurrencyState(currencyCode));
  }
}
