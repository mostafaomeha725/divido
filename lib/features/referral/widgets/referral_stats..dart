import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReferralStats extends StatelessWidget {
  const ReferralStats({
    super.key,
    this.friendsJoined = 0,
    this.friendsInvested = 0,
  });

  final int friendsJoined;
  final int friendsInvested;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ReferralStatCard(
            title: S().friendsJoined,
            value: friendsJoined.toString(),
            iconAsset: Assets.link,
            backgroundColor: const Color(0xFffff1e5),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _ReferralStatCard(
            title: S().friendsInvested,
            value: friendsInvested.toString(),
            iconAsset: Assets.charted,
            backgroundColor: const Color(0xFFF3F3F3),
          ),
        ),
      ],
    );
  }
}

class _ReferralStatCard extends StatelessWidget {
  const _ReferralStatCard({
    required this.title,
    required this.value,
    required this.iconAsset,
    required this.backgroundColor,
  });

  final String title;
  final String value;
  final String iconAsset;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          AppSVG(assetName: iconAsset, width: 34.w, height: 34.h),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title,
                  style: font12w500.copyWith(fontSize: 12.sp),
                  maxLines: 1,
                ),
                SizedBox(height: 4.h),
                AppText(
                  value,
                  style: font12w700.copyWith(
                    fontSize: 12.sp,
                    color: const Color(0xFFFF7000),
                  ),
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
