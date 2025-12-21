part of 'investment_cubit.dart';

sealed class InvestmentState extends Equatable {
  const InvestmentState();

  @override
  List<Object> get props => [];
}

final class InvestmentInitial extends InvestmentState {}

// Calculate Returns States
final class CalculateReturnsLoading extends InvestmentState {}

final class CalculateReturnsSuccess extends InvestmentState {
  final CalculateReturnsData data;

  const CalculateReturnsSuccess({required this.data});

  @override
  List<Object> get props => [data];
}

final class CalculateReturnsFailure extends InvestmentState {
  final String message;

  const CalculateReturnsFailure({required this.message});

  @override
  List<Object> get props => [message];
}

// Invest with Wallet States
final class InvestWalletLoading extends InvestmentState {}

final class InvestWalletSuccess extends InvestmentState {
  final InvestmentWalletData data;

  const InvestWalletSuccess({required this.data});

  @override
  List<Object> get props => [data];
}

final class InvestWalletFailure extends InvestmentState {
  final String message;

  const InvestWalletFailure({required this.message});

  @override
  List<Object> get props => [message];
}

// Invest with Card States
final class InvestCardLoading extends InvestmentState {}

final class InvestCardSuccess extends InvestmentState {
  final InvestmentCardData data;

  const InvestCardSuccess({required this.data});

  @override
  List<Object> get props => [data];
}

final class InvestCardFailure extends InvestmentState {
  final String message;

  const InvestCardFailure({required this.message});

  @override
  List<Object> get props => [message];
}

