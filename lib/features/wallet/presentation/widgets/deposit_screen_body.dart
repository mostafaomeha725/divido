import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/safe_print.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:divido/features/wallet/presentation/widgets/withdrawal_amount_widget.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DepositScreenBody extends StatefulWidget {
  const DepositScreenBody({super.key, required this.price});
  final String price;

  @override
  State<DepositScreenBody> createState() => _DepositScreenBodyState();
}

class _DepositScreenBodyState extends State<DepositScreenBody> {
  late final WalletCubit walletCubit;
  int amount = 0;
  String totalBalance = '';

  @override
  void initState() {
    super.initState();
    walletCubit = context.read<WalletCubit>();
    totalBalance = widget.price;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WalletCubit, WalletState>(
      listener: (context, state) {
        safePrint(state.toString());
        if (state is WalletSuccess) {
          safePrint(state.walletData.totalBalance.toString());
          totalBalance = state.walletData.totalBalance.toString();
          setState(() {});
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              AppText(
                S().totalBalance,
                style: font16w400.copyWith(color: Color(0xff8a8a8a)),
              ),
              SizedBox(height: 16.h),
              AppText(
                totalBalance,
                style: font32w700.copyWith(color: Color(0xffFF7000)),
              ),
              SizedBox(height: 32.h),
              AppText(S().withdrawalAmount, style: font18w700),
              SizedBox(height: 8.h),
              WithdrawalAmountWidget(
                onSelect: (amount) {
                  this.amount = amount ?? 0;
                },
              ),
              SizedBox(height: 16.h),
              // AppText(S().paymentMethod, style: font18w700),
              // SizedBox(height: 18.h),
              // CreditCardSelection(),
              AppButton(
                text: S().continueText,
                onPressed: () {
                  if (amount == 0) return;

                  walletCubit.deposit(amount: amount);
                },
                color: const Color(0xffFF7000),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
