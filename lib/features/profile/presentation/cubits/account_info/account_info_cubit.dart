import 'package:bloc/bloc.dart';
import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:divido/features/profile/data/repository/account_info_repository.dart';
import 'package:equatable/equatable.dart';

part 'account_info_state.dart';

class AccountInfoCubit extends Cubit<AccountInfoState> {
  AccountInfoCubit() : super(AccountInfoInitial());

  final AccountInfoRepository _repository = AccountInfoRepository(
    sl<NetworkService>(),
  );

  Future<void> getAccountInfo() async {
    emit(AccountInfoLoading());
    showLoading();

    final result = await _repository.getAccountInfo();

    hideLoading();

    result.fold(
      (failure) {
        showError(failure.message);
        emit(AccountInfoFailure(failure.message));
      },
      (response) {
        if (response.success && response.data != null) {
          emit(AccountInfoSuccess(response.data!));
        } else {
          showError(response.message);
          emit(AccountInfoFailure(response.message));
        }
      },
    );
  }
}
