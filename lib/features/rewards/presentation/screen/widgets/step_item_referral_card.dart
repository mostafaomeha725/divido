import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StepItemReferralCard extends StatelessWidget {
  const StepItemReferralCard({
    super.key,
    required this.number,
    this.iconAsset,
    required this.title,
    required this.description,
    required this.showLine,
  });

  final String number;
  final String? iconAsset;
  final String title;
  final String description;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    final laneWidth = 52.w;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: laneWidth,
          child: Column(
            children: [
              SizedBox(
                width: 45.w,
                height: 45.w,
                child: iconAsset != null
                    ? AppSVG(assetName: iconAsset!, width: 45.w, height: 45.w)
                    : Container(
                        width: 45.w,
                        height: 45.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFFD7B5),
                        ),
                        child: AppText(
                          number,
                          style: font24w700.copyWith(fontSize: 24.sp),
                          alignment: AlignmentDirectional.center,
                        ),
                      ),
              ),
              if (showLine)
                Align(
                  alignment: AlignmentDirectional.topCenter,
                  child: Container(
                    margin: EdgeInsets.only(top: 8.h, bottom: 10.h),
                    width: 3.w,
                    height: 58.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF191410),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(title, style: font16w700.copyWith(fontSize: 16.sp)),
              SizedBox(height: 2.h),
              AppText(
                description,
                style: font12w400.copyWith(
                  fontSize: 12.sp,
                  color: const Color(0xff8A8A8A),
                ),
                overflow: TextOverflow.visible,
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ],
    );
  }
}
