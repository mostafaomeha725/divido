part of 'currencies_cubit.dart';

sealed class CurrenciesState extends Equatable {
  const CurrenciesState();

  @override
  List<Object> get props => [];
}

final class CurrenciesInitial extends CurrenciesState {}

final class CurrenciesLoading extends CurrenciesState {}

final class CurrenciesSuccess extends CurrenciesState {
  final Map<String, Currency> currencies;

  const CurrenciesSuccess(this.currencies);

  @override
  List<Object> get props => [currencies];
}

final class CurrenciesFailure extends CurrenciesState {
  final String message;

  const CurrenciesFailure(this.message);

  @override
  List<Object> get props => [message];
}

final class SetCurrencySuccess extends CurrenciesState {
  final String currencyCode;

  const SetCurrencySuccess(this.currencyCode);

  @override
  List<Object> get props => [currencyCode];
}
