import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/single_property/data/models/investment_response.dart';
import 'package:divido/features/single_property/data/repository/investment_repository.dart';
import 'package:divido/generated/l10n.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'investment_state.dart';

class InvestmentCubit extends Cubit<InvestmentState> {
  final InvestmentRepository repository;

  InvestmentCubit(this.repository) : super(InvestmentInitial());

  String selectedPaymentMethod = S().wallet;
  int selectedAmount = 25000;

  Future<void> calculateReturns({
    required int propertyId,
    required double amount,
  }) async {
    emit(CalculateReturnsLoading());
    showLoading();

    final result = await repository.calculateReturns(
      propertyId: propertyId,
      amount: amount,
    );

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(CalculateReturnsSuccess(data: result.getRight()!.data!));
      } else {
        final errorMessage =
            result.getRight()?.message ?? 'An error occurred';
        showError(errorMessage);
        emit(CalculateReturnsFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(CalculateReturnsFailure(message: errorMessage));
    }
  }

  Future<void> investWithWallet({
    required int propertyId,
    required double amount,
  }) async {
    emit(InvestWalletLoading());
    showLoading();

    final result = await repository.investWithWallet(
      propertyId: propertyId,
      amount: amount,
    );

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(InvestWalletSuccess(data: result.getRight()!.data!));
      } else {
        final errorMessage =
            result.getRight()?.message ?? 'An error occurred';
        showError(errorMessage);
        emit(InvestWalletFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(InvestWalletFailure(message: errorMessage));
    }
  }

  Future<void> investWithCard({
    required int propertyId,
    required double amount,
  }) async {
    emit(InvestCardLoading());
    showLoading();

    final result = await repository.investWithCard(
      propertyId: propertyId,
      amount: amount,
    );

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(InvestCardSuccess(data: result.getRight()!.data!));
      } else {
        final errorMessage =
            result.getRight()?.message ?? 'An error occurred';
        showError(errorMessage);
        emit(InvestCardFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(InvestCardFailure(message: errorMessage));
    }
  }

  void selectPaymentMethod(String method) {
    selectedPaymentMethod = method;
  }

  void invest({required int propertyId}) {
    if (selectedPaymentMethod == S().wallet) {
      investWithWallet(
        propertyId: propertyId,
        amount: selectedAmount.toDouble(),
      );
    } else if (selectedPaymentMethod == S().card) {
      investWithCard(
        propertyId: propertyId,
        amount: selectedAmount.toDouble(),
      );
    }
  }

  void setAmount(int selectedAmount) {
    this.selectedAmount = selectedAmount;
  }
}
