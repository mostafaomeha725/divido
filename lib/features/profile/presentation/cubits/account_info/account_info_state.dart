part of 'account_info_cubit.dart';

abstract class AccountInfoState extends Equatable {
  const AccountInfoState();

  @override
  List<Object?> get props => [];
}

class AccountInfoInitial extends AccountInfoState {}

class AccountInfoLoading extends AccountInfoState {}

class AccountInfoSuccess extends AccountInfoState {
  final AccountInfoData accountInfo;

  const AccountInfoSuccess(this.accountInfo);

  @override
  List<Object?> get props => [accountInfo];
}

class AccountInfoFailure extends AccountInfoState {
  final String message;

  const AccountInfoFailure(this.message);

  @override
  List<Object?> get props => [message];
}
