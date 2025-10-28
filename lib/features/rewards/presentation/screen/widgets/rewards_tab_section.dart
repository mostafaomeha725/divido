import 'package:divido/features/rewards/presentation/cubit/reward_tier_cubit.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/all_level_badges_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/refer_and_earn_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/rewards_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/rewards_earns_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RewardsTapSection extends StatelessWidget {
  const RewardsTapSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 60.h),
            BlocBuilder<RewardTierCubit, RewardTierState>(
              buildWhen: (previous, current) {
                return current is RewardTierSuccess;
              },
              builder: (context, state) {
                if (state is RewardTierSuccess) {
                  return RewardsCard(tierData: state.tierData);
                }
                return const SizedBox.shrink();
              },
            ),
            SizedBox(height: 20.h),
            AllLevelBadgesCard(),
            SizedBox(height: 20.h),
            BlocBuilder<RewardTierCubit, RewardTierState>(
              buildWhen: (previous, current) {
                return current is RewardsSuccess;
              },
              builder: (context, state) {
                if (state is RewardsSuccess) {
                  return RewardsEarnsCard(
                    rewardsData: state.rewardsData,
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            SizedBox(height: 20.h),
            ReferAndEarnCard(),
            SizedBox(height: 54.h),
          ],
        ),
      ),
    );
  }
}
