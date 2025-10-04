import 'package:flutter/foundation.dart';
import '/core/cache/preferences_storage.dart';
import '/core/cache/preferences_storage_keys.dart';
import '/core/di/services_locator.dart';

class CurrencyNotifier extends ValueNotifier<String> {
  CurrencyNotifier()
    : super(
        sl<PreferencesStorage>().getString(
              key: PreferencesKeys.currentCurrency,
            ) ??
            'EGP',
      );

  void changeCurrency(String currencyCode) {
    value = currencyCode;
    sl<PreferencesStorage>().putString(
      key: PreferencesKeys.currentCurrency,
      value: currencyCode,
    );
  }
}
