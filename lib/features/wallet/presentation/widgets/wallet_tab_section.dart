import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/currencies/currencies_cubit.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:divido/features/wallet/presentation/widgets/deposit_withdrawl_card.dart';
import 'package:divido/features/wallet/presentation/widgets/latest_activity_card.dart';
import 'package:divido/features/wallet/presentation/widgets/protecting_financial_card.dart';
import 'package:divido/features/wallet/presentation/widgets/title_activity.dart';
import 'package:divido/features/wallet/presentation/widgets/wallet_appbar.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class WalletTabSection extends StatelessWidget {
  const WalletTabSection({super.key, this.walletData});

  final WalletData? walletData;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          backgroundColor: Color(0XFFEBEBEB),
          elevation: 0,
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          title: WalletAppbar(
            currency: walletData?.currency,
            onChooseCurrency: (currency) async {
              await context.read<CurrenciesCubit>().setCurrency(
                currency.id.toInt(),
              );
              context.read<WalletCubit>().getWalletData();
            },
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                DepositWithdrawlCard(walletData: walletData),
                SizedBox(height: 26.h),

                const ProtectingFinancialCard(),
                SizedBox(height: 32.h),

                const TitleActivity(),
                SizedBox(height: 10.h),

                // Display recent transactions from API
                if (walletData?.recentTransactions.isNotEmpty == true)
                  ...walletData!.recentTransactions.map(
                    (transaction) => LatestActivityCard(
                      amount: transaction.amount.toStringAsFixed(2),
                      date: transaction.transactionDate,
                      type: transaction.type,
                      isDeposit:
                          transaction.type.toLowerCase() !=
                          'withdraw',
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.only(top: 16.h, bottom: 16.h),
                    child: Center(
                      child: Column(
                        children: [
                          AppSVG(assetName: Assets.noActivity),
                          SizedBox(height: 16.h),
                          AppText(
                            S().noActivityYet,
                            style: font20w700.copyWith(
                              color: const Color(0xFF1E1E1E),
                            ),
                            alignment: AlignmentDirectional.center,
                          ),
                          SizedBox(height: 8.h),
                          AppText(
                            S().recentTransactionsPlaceholder,
                            style: font16w400.copyWith(
                              color: const Color(0xFF8A8A8A),
                            ),
                            textAlign: TextAlign.center,
                            alignment: AlignmentDirectional.center,
                          ),
                        ],
                      ),
                    ),
                  ),

                if (walletData?.recentTransactions.isNotEmpty == true)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    child: AppButton(
                      text: S().viewAllTransactions,
                      onPressed: () {
                        GoRouter.of(
                          context,
                        ).push(Routes.allTransactionsScreen);
                      },
                      color: const Color(0xfffff1e5),
                      borderColor: const Color(0xffFF7000),
                      textColor: const Color(0xffFF7000),
                      textWeight: FontWeight.w500,
                      textSize: 18.sp,
                    ),
                  ),

                // Padding(
                //   padding: EdgeInsets.symmetric(
                //     horizontal: 16.w,
                //     vertical: 16.h,
                //   ),
                //   child: AppText(S().myCards, style: font18w700),
                // ),

                // AddedNewCard(
                //   text: S().addCardInfo,
                //   onpressed: () {
                //     GoRouter.of(context).push(Routes.addNewCardScreen);
                //   },
                //   textbutton: S().addNewCard,
                //   assetName: Assets.creditcard,
                // ),

                // Padding(
                //   padding: EdgeInsets.symmetric(
                //     horizontal: 16.w,
                //     vertical: 16.h,
                //   ),
                //   child: AppText(S().myBankAccounts, style: font18w700),
                // ),

                // AddedNewCard(
                //   text: S().addBankInfo,
                //   textbutton: S().addNewBankAccount,
                //   assetName: Assets.bank,
                //   onpressed: () {
                //     GoRouter.of(context).push(Routes.addNewBankScreen);
                //   },
                // ),
                SizedBox(height: 22.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
