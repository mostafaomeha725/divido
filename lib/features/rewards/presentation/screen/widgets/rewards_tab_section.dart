import 'package:divido/features/rewards/presentation/screen/widgets/all_level_badges_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/refer_and_earn_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/rewards_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/rewards_earns_card.dart';
import 'package:flutter/material.dart';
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
            RewardsCard(),
            SizedBox(height: 20.h),
            AllLevelBadgesCard(),
            SizedBox(height: 20.h),
            RewardsEarnsCard(),
            SizedBox(height: 20.h),
            ReferAndEarnCard(),
            SizedBox(height: 54.h),
          ],
        ),
      ),
    );
  }
}
