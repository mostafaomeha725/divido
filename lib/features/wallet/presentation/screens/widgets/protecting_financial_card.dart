import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProtectingFinancialCard extends StatelessWidget {
  const ProtectingFinancialCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.h,
      padding: EdgeInsets.all(16.w),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: const Color(0xFFFF7000),
            width: 1.5.w,
          ),
          left: BorderSide(
            color: const Color(0xFFFF7000),
            width: 1.5.w,
          ),
          right: BorderSide(
            color: const Color(0xFFFF7000),
            width: 1.5.w,
          ),
        ),
        borderRadius: BorderRadius.circular(12.r),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromRGBO(248, 153, 57, 0.3),
            Color.fromRGBO(255, 255, 255, 0.3),
          ],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  S().protectingFuture,
                  style: font16w700.copyWith(
                    color: const Color(0xFF1E1710),
                  ),
                ),
                SizedBox(height: 5.h),
                AppText(
                  S().securityInfo,
                  overflow: TextOverflow.visible,
                  style: font10w400.copyWith(
                    color: const Color(0xFF1E1710),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          AppSVG(assetName: Assets.securitylock),
        ],
      ),
    );
  }
}
