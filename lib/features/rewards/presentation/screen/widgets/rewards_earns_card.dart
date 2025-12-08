import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/rewards/data/model/rewards_response.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/mini_rewards_earns_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RewardsEarnsCard extends StatelessWidget {
  const RewardsEarnsCard({super.key, required this.rewardsData});

  final RewardsData rewardsData;

  String _getSafeAmount(int index) {
    if (rewardsData.items.isNotEmpty &&
        index < rewardsData.items.length) {
      return rewardsData.items[index].amount.toString();
    }
    return "0";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xffEDEDED)),
      ),
      child: Column(
        children: [
          AppText(
            S().rewardsEarned,
            style: font16w400.copyWith(
              fontSize: 16.sp,
              color: const Color(0xFF8A8A8A),
            ),
          ),
          SizedBox(height: 6.h),
          AppText(
            '${rewardsData.totalEarned} EGP',
            style: font32w700.copyWith(
              fontSize: 32.sp,
              color: const Color(0xFFFF7000),
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: MiniRewardsEarnsCard(
                  title: S().cashback,
                  subtitle: '${_getSafeAmount(0)} EGP',
                  assetName: Assets.coines,
                ),
              ),
              Expanded(
                child: MiniRewardsEarnsCard(
                  title: S().referrals,
                  subtitle: '${_getSafeAmount(1)} EGP',
                  assetName: Assets.user,
                ),
              ),
              Expanded(
                child: MiniRewardsEarnsCard(
                  title: S().promotions,
                  subtitle: '${_getSafeAmount(2)} EGP',
                  assetName: Assets.hugeiconsDiscount,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
