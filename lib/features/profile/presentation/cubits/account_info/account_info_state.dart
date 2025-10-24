part of 'account_info_cubit.dart';

sealed class AccountInfoState extends Equatable {
  const AccountInfoState();

  @override
  List<Object> get props => [];
}

final class AccountInfoInitial extends AccountInfoState {}
