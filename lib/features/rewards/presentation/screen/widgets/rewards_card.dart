import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/rewards/data/model/tier_response.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/rewards_card_line.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RewardsCard extends StatelessWidget {
  const RewardsCard({super.key, required this.tierData});

  final TierData tierData;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        gradient: const RadialGradient(
          center: Alignment.topRight,
          radius: 0.7,
          colors: [Color(0xFFFF6B00), Color(0xFFF6F6F6)],
          stops: [0.0, 1.0],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppImage(imageUrl: tierData.icon),
          SizedBox(height: 8.h),
          AppText(
            tierData.title,
            style: font14w700.copyWith(fontSize: 14.sp),
            alignment: AlignmentDirectional.center,
          ),
          AppText(
            tierData.assignedDate,
            // AppDateTime.utcToLocalDateOnly(tierData.assignedDate),
            style: font12w400.copyWith(fontSize: 12.sp),
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                S().bronze,
                style: font12w400.copyWith(fontSize: 12.sp),
              ),
              AppText(
                S().silver,
                style: font12w400.copyWith(fontSize: 12.sp),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                '${tierData.amountFrom} EGP',
                style: font10w400.copyWith(
                  fontSize: 10.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
              AppText(
                '${tierData.amountTo} EGP',
                style: font10w400.copyWith(
                  fontSize: 10.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          RewardsCardLine(
            widthFactor: tierData.amountFrom / tierData.amountTo,
          ),
        ],
      ),
    );
  }
}
