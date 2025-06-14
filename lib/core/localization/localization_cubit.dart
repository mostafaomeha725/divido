import 'package:flutter_bloc/flutter_bloc.dart';
import '/core/cache/preferences_storage.dart';
import '/core/cache/preferences_storage_keys.dart';
import '/core/di/services_locator.dart';

import 'localization_state.dart';

class LocalizationCubit extends Cubit<LocalizationState> {
  LocalizationCubit() : super(LocalizationInitial());

  Future<void> changeLanguage({required String language}) async {
    await sl<PreferencesStorage>().putString(
      key: PreferencesKeys.currentLanguage,
      value: language,
    );

    emit(UpdateLocalizationState());
  }
}
