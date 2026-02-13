import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/widgets/dashed_border_painter.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class WeeklyLedgerCard extends StatelessWidget {
  const WeeklyLedgerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: CustomPaint(
        painter: DashedBorderPainter(),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 22.w),
          decoration: BoxDecoration(
            color: const Color(0xFFfff0e5),
            borderRadius: BorderRadius.circular(32.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: const BoxDecoration(
                  color: Color(0xFFFF6D00),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.email_outlined,
                  color: Colors.white,
                  size: 32.sp,
                ),
              ),
              SizedBox(height: 24.h),

              AppText(
                S().weeklyLedger,
                style: font22w700.copyWith(
                  color: Color(0xff18181B),
                  fontWeight: FontWeight.w900,
                ),
                alignment: AlignmentDirectional.center,
              ),
              SizedBox(height: 6.h),

              AppText(
                S().curatedInsights,
                textAlign: TextAlign.center,
                style: font16w500.copyWith(color: Color(0XFF52525B)),
                maxLines: 3,
                alignment: AlignmentDirectional.center,
              ),
              SizedBox(height: 18.h),

              AppButton(
                text: S().subscribe,
                onPressed: () {},
                margin: EdgeInsets.symmetric(horizontal: 56.w),
                radius: 32.r,
                height: 48.h,
                textSize: 16.sp,
                color: Color(0xffFF6B00),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
