import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/wallet/data/model/all_transactions_response.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit(this.networkService) : super(WalletInitial());

  final NetworkService networkService;

  Future<void> getWalletData() async {
    emit(WalletLoading());
    showLoading();

    final response = await networkService.getData(
      endPoint: EndPoints.wallet,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(WalletFailure(message: failure.message));
      },
      (response) {
        final walletResponse = WalletResponse.fromJson(response);
        if (walletResponse.success) {
          emit(WalletSuccess(walletData: walletResponse.data!));
        } else {
          showError(walletResponse.message);
          emit(WalletFailure(message: walletResponse.message));
        }
      },
    );
  }

  Future<void> getAllTransactions() async {
    emit(WalletLoading());
    showLoading();

    final response = await networkService.getData(
      endPoint: EndPoints.allTransactions,
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(WalletFailure(message: failure.message));
      },
      (response) {
        final allTransactionsResponse =
            AllTransactionsResponse.fromJson(response);
        if (allTransactionsResponse.success) {
          emit(
            AllTransactionsSuccess(
              allTransactionsData: allTransactionsResponse.data!,
            ),
          );
        } else {
          showError(allTransactionsResponse.message);
          emit(
            AllTransactionsFailure(
              message: allTransactionsResponse.message,
            ),
          );
        }
      },
    );
  }

  

}
