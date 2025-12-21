part of 'wallet_cubit.dart';

abstract class WalletState extends Equatable {
  const WalletState();

  @override
  List<Object> get props => [];
}

class WalletInitial extends WalletState {}

class WalletLoading extends WalletState {}

class WalletSuccess extends WalletState {
  final WalletData walletData;

  const WalletSuccess({required this.walletData});

  @override
  List<Object> get props => [walletData];
}

class WalletFailure extends WalletState {
  final String message;

  const WalletFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class AllTransactionsSuccess extends WalletState {
  final AllTransactionsData allTransactionsData;

  const AllTransactionsSuccess({required this.allTransactionsData});

  @override
  List<Object> get props => [allTransactionsData];
}

class AllTransactionsFailure extends WalletState {
  final String message; 

  const AllTransactionsFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class DepositSuccess extends WalletState {
  final String redirectUrl;

  const DepositSuccess({required this.redirectUrl});

  @override
  List<Object> get props => [redirectUrl];
}

class DepositFailure extends WalletState {
  final String message;   

  const DepositFailure({required this.message});

  @override
  List<Object> get props => [message];
}