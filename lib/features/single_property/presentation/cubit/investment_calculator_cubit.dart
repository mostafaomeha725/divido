import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/single_property/data/models/investment_response.dart';
import 'package:divido/features/single_property/data/repository/investment_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'investment_calculator_state.dart';

class InvestmentCalculatorCubit
    extends Cubit<InvestmentCalculatorState> {
  final InvestmentRepository repository;

  InvestmentCalculatorCubit(this.repository)
    : super(InvestmentCalculatorInitial());

  int propertyId = 0;

  Future<void> initCalculateInvestment({
    required int propertyId,
    required double amount,
    required int years,
  }) async {
    this.propertyId = propertyId;
    emit(InvestmentCalculatorLoading());
    showLoading();

    final result = await repository.calculateInvestment(
      propertyId: propertyId,
      amount: amount,
      years: years,
    );

    hideLoading();

    if (result.isRight()) {
      if (result.getRight()?.success == true &&
          result.getRight()?.data != null) {
        emit(
          InvestmentCalculatorSuccess(data: result.getRight()!.data!),
        );
      } else {
        final errorMessage =
            result.getRight()?.message ?? 'An error occurred';
        showError(errorMessage);
        emit(InvestmentCalculatorFailure(message: errorMessage));
      }
    } else {
      final errorMessage =
          result.getLeft()?.message ?? 'An error occurred';
      showError(errorMessage);
      emit(InvestmentCalculatorFailure(message: errorMessage));
    }
  }

  Future<void> calculateInvestment({required double amount}) async {
    await initCalculateInvestment(
      propertyId: propertyId,
      amount: amount,
      years: 5,
    );
  }
}
