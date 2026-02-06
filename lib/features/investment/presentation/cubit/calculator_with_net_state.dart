part of 'calculator_with_net_cubit.dart';

sealed class CalculatorWithNetState {
  const CalculatorWithNetState();
}

final class CalculatorWithNetInitial extends CalculatorWithNetState {}

final class CalculatorWithNetLoading extends CalculatorWithNetState {}

final class CalculatorWithNetSuccess extends CalculatorWithNetState {
  final CalculatorWithNetData data;

  CalculatorWithNetSuccess(this.data);
}

final class CalculatorWithNetFailure extends CalculatorWithNetState {
  final String message;

  CalculatorWithNetFailure(this.message);
}
