import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:divido/features/wallet/presentation/widgets/balance_card_button.dart';
import 'package:divido/features/wallet/presentation/widgets/balance_card_rewards.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DepositWithdrawlCard extends StatelessWidget {
  const DepositWithdrawlCard({super.key, this.walletData});

  final WalletData? walletData;

  @override
  Widget build(BuildContext context) {
    final totalBalance = walletData?.totalBalance ?? 0.0;
    final rewardsBalance = walletData?.rewardsBalance ?? 0.0;
    final currencyCode = walletData?.currency.currencyCode ?? 'SAR';

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffEBEBEB),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(38.r),
          bottomRight: Radius.circular(38.r),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          AppText(
            S().totalBalance,
            style: font16w400,
            alignment: AlignmentDirectional.center,
          ),
          AppText(
            '${totalBalance.toStringAsFixed(2)} $currencyCode',
            style: font32w700,
            alignment: AlignmentDirectional.center,
          ),
          BalanceCardRewards(
            title: '+${rewardsBalance.toStringAsFixed(2)}',
            subtitle: S().rewardsBalance,
            currencyCode: currencyCode,
          ),
          SizedBox(height: 24.h),
          BalanceCardButton(
            price: '${totalBalance.toStringAsFixed(2)} $currencyCode',
          ),
          SizedBox(height: 28.h),
          Center(
            child: Container(
              height: 6.h,
              width: 45.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36.r),
                color: const Color(0xff2A2A2A),
              ),
            ),
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
