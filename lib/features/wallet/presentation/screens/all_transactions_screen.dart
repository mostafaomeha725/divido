import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:divido/features/wallet/presentation/widgets/all_transactions_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllTransactionsScreen extends StatelessWidget {
  const AllTransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<WalletCubit>()..getAllTransactions(),
      child: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          if (state is AllTransactionsFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}'),
                  ElevatedButton(
                    onPressed: () {
                      context
                          .read<WalletCubit>()
                          .getAllTransactions();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is AllTransactionsSuccess) {
            return AllTransactionsBody(
              allTransactionsData: state.allTransactionsData,
            );
          }
          return const AllTransactionsBody();
        },
      ),
    );
  }
}
