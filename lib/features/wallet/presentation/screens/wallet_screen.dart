import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/profile/presentation/cubits/currencies/currencies_cubit.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:divido/features/wallet/presentation/widgets/wallet_tab_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<WalletCubit>()..getWalletData(),
        ),
        BlocProvider(create: (context) => sl<CurrenciesCubit>()),
      ],
      child: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          if (state is WalletLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WalletFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: //${state.message}'),
                  ElevatedButton(
                    onPressed: () {
                      context.read<WalletCubit>().getWalletData();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is WalletSuccess) {
            return WalletTabSection(walletData: state.walletData);
          }
          return const WalletTabSection();
        },
      ),
    );
  }
}
