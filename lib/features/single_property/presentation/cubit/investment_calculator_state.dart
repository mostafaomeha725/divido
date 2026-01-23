part of 'investment_calculator_cubit.dart';

sealed class InvestmentCalculatorState extends Equatable {
  const InvestmentCalculatorState();

  @override
  List<Object> get props => [];
}

final class InvestmentCalculatorInitial extends InvestmentCalculatorState {}

final class InvestmentCalculatorLoading extends InvestmentCalculatorState {}

final class InvestmentCalculatorSuccess extends InvestmentCalculatorState {
  final InvestmentCalculatorData data;

  const InvestmentCalculatorSuccess({required this.data});

  @override
  List<Object> get props => [data];
}

final class InvestmentCalculatorFailure extends InvestmentCalculatorState {
  final String message;

  const InvestmentCalculatorFailure({required this.message});

  @override
  List<Object> get props => [message];
}
