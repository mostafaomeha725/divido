import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MiniRewardsEarnsCard extends StatelessWidget {
  const MiniRewardsEarnsCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.assetName,
  });

  final String title;
  final String subtitle;
  final String assetName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
      margin: EdgeInsets.symmetric(horizontal: 2.w),
      decoration: BoxDecoration(
        color: const Color(0xffF6F6F6),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffFFEADA),
            ),
            child: AppSVG(
              assetName: assetName,
              color: const Color(0xffFF7000),
              width: 20.w,
              height: 20.h,
            ),
          ),
          SizedBox(height: 8.h),
          AppText(
            title,
            style: font12w400.copyWith(
              fontSize: 12.sp,
              color: const Color(0xff8A8A8A),
            ),
          ),
          SizedBox(height: 4.h),
          AppText(subtitle, style: font14w700.copyWith(fontSize: 14.sp)),
        ],
      ),
    );
  }
}
