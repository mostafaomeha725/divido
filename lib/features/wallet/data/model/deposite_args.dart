import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';

class DepositArgs {
  final String amount;
  final WalletCubit walletCubit;

  DepositArgs({
    required this.amount,
    required this.walletCubit,
  });
}