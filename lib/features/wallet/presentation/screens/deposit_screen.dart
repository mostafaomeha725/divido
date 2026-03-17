import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:divido/features/wallet/presentation/screens/webview_pay_screen.dart';
import 'package:divido/features/wallet/presentation/widgets/deposit_screen_body.dart';
import 'package:divido/features/wallet/presentation/widgets/deposit_successful_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DepositScreen extends StatelessWidget {
  const DepositScreen({super.key, required this.price});
  final String price;

  @override
  Widget build(BuildContext context) {
    return BlocListener<WalletCubit, WalletState>(
      listenWhen: (previous, current) => current is DepositSuccess,
      listener: (context, state) {
        if (state is DepositSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return WebviewPayScreen(
                  redirectUrl: state.redirectUrl,
                );
              },
            ),
          ).then((value) {
            if (context.mounted) {
              context.read<WalletCubit>().getWalletData();
              if (value == true) {
                DepositSuccessfulSheet.depositSuccessfulSheet(
                  context: context,
                );
              }
            }
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: AppbarProfile(text: S().deposit, iswidget: false),
        ),
        body: DepositScreenBody(price: price),
      ),
    );
  }
}
