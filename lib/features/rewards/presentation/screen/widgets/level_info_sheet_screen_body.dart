import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LevelInfoSheetScreenBody extends StatelessWidget {
  const LevelInfoSheetScreenBody({
    super.key,
    required this.assetName,
    required this.levelName,
  });

  final String assetName;
  final String levelName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 36.w),
      child: Column(
        children: [
          AppAsset(assetName: assetName),
          SizedBox(height: 12.h),
          AppText(
            levelName,
            style: font18w700.copyWith(fontSize: 18.sp),
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText(
                '0 – 999 EGP',
                style: font16w700.copyWith(
                  fontSize: 16.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
              SizedBox(width: 6.w),
              AppText(
                S().invested,
                style: font16w700.copyWith(
                  fontSize: 16.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              AppSVG(assetName: Assets.stars),
              SizedBox(width: 15.w),
              AppText(
                S().cashbackRate,
                style: font16w400.copyWith(
                  fontSize: 16.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              AppSVG(assetName: Assets.stars),
              SizedBox(width: 15.w),
              AppText(
                S().referralBonus,
                style: font16w400.copyWith(
                  fontSize: 16.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              AppSVG(assetName: Assets.stars),
              SizedBox(width: 15.w),
              AppText(
                S().supportAccess,
                style: font16w400.copyWith(
                  fontSize: 16.sp,
                  color: const Color(0xff8A8A8A),
                ),
              ),
            ],
          ),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }
}
