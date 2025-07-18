abstract class CurrencyState {}

class CurrencyInitial extends CurrencyState {}

class UpdateCurrencyState extends CurrencyState {
  final String currencyCode;

  UpdateCurrencyState(this.currencyCode);
}
