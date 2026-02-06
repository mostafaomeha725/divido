part of 'portfolio_cubit.dart';

sealed class PortfolioState {
  const PortfolioState();
}

final class PortfolioInitial extends PortfolioState {}

final class PortfolioLoading extends PortfolioState {}

final class PortfolioSuccess extends PortfolioState {
  final PortfolioData data;
  final String selectedRange;

  PortfolioSuccess(this.data, {this.selectedRange = '1M'});
}

final class PortfolioFailure extends PortfolioState {
  final String message;

  PortfolioFailure(this.message);
}
