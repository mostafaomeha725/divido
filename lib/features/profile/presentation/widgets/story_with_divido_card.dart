import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryWithDividoCard extends StatelessWidget {
  const StoryWithDividoCard({
    super.key,
    required this.text1,
    required this.text2,
    required this.text3,
  });

  final String text1;
  final String text2;
  final String text3;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Directionality.of(context) == TextDirection.rtl;

    return Container(
      height: 164.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E8),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: -30.h,
            left: 40.w,
            child: AppSVG(assetName: Assets.storydown),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: AppSVG(assetName: Assets.storyup),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 26.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: isArabic
                      ? [
                          AppText(
                            text2,
                            style: font32w700.copyWith(
                              color: const Color(0xffFF7000),
                            ),
                          ),
                          SizedBox(width: 4.w),
                          AppText(text1, style: font32w700),
                        ]
                      : [
                          AppText(text1, style: font32w700),
                          SizedBox(width: 4.w),
                          AppText(
                            text2,
                            style: font32w700.copyWith(
                              color: const Color(0xffFF7000),
                            ),
                          ),
                        ],
                ),
                SizedBox(height: 8.h),
                AppText(
                  text3,
                  style: font16w400.copyWith(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff4B5563),
                  ),
                  maxLines: 3,
                  alignment: AlignmentDirectional.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
