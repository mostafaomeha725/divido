import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WhyInvestmentInEgypt extends StatelessWidget {
  const WhyInvestmentInEgypt({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 24.w),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.rocket_launch_outlined, size: 24.w),
              SizedBox(width: 10.w),
              AppText(S().whyInvestInEgypt, style: font18w500),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: Colors.grey.withOpacity(0.2),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppText(
                    S().egyptOutperforming,
                    style: font14w400,
                    overflow: TextOverflow.visible,
                  ),
                ),
                AppSVG(assetName: Assets.egypt, width: 31.w, height: 31.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
