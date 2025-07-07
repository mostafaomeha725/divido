import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GuaranteedCard extends StatelessWidget {
  const GuaranteedCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 18.h),
      margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          stops: [0.3107, 1.1381],
          colors: [
            Color.fromRGBO(248, 153, 57, 0.3),
            Color.fromRGBO(255, 255, 255, 0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Color(0xffDCDCDC)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppSVG(assetName: Assets.safety, width: 35.w, height: 35.h),
                  SizedBox(width: 8.w),
                  AppText(
                    S().rentGuarantee,
                    style: font16w600.copyWith(color: Color(0xffFF7000)),
                  ),
                ],
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.black,
                size: 24.sp,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          AppText(
            S().firstRentPayout,
            style: font14w400.copyWith(color: Color(0xffFF7000)),
          ),
        ],
      ),
    );
  }
}
