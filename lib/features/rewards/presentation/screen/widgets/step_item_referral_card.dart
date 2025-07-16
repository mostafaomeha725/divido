import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StepItemReferralCard extends StatelessWidget {
  const StepItemReferralCard({
    super.key,
    required this.number,
    required this.title,
    required this.description,
    required this.showLine,
  });

  final String number;
  final String title;
  final String description;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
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
            if (showLine)
              Container(
                margin: EdgeInsets.symmetric(vertical: 4.h),
                width: 2.w,
                height: 32.h,
                color: const Color(0xffDCDCDC),
              ),
          ],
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
