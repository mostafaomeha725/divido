import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_starategy.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeasingStrategyCard extends StatelessWidget {
  const LeasingStrategyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.home_outlined,
                  color: const Color(0xFFFF7000),
                  size: 24.sp,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(S().viewGlobalBreakdown, style: font14w500),
                      SizedBox(height: 4.h),
                      AppText(
                        S().leasingStrategyDesc,
                        style: font14w400.copyWith(
                          color: const Color(0xff8A8A8A),
                        ),
                        overflow: TextOverflow.visible,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          InvestmentStarategy(
            assetName: Assets.homeCheck,
            title: S().propertyManager,
            icon: Icons.info_outline_rounded,
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Divider(color: const Color(0xffDCDCDC)),
                SizedBox(height: 20.h),
                AppText(S().propertyStatus, style: font12w500),
                SizedBox(height: 8.h),
                AppText(
                  S().readyForRent,
                  style: font14w700.copyWith(color: const Color(0xff8A8A8A)),
                ),
                SizedBox(height: 8.h),
                AppText(
                  S().currentlyVacant,
                  style: font14w400.copyWith(color: const Color(0xff8A8A8A)),
                ),
                SizedBox(height: 20.h),
                Divider(color: const Color(0xffDCDCDC)),
                SizedBox(height: 20.h),
                AppText(S().expectedGrossRent, style: font12w500),
                SizedBox(height: 6.h),
                AppText(
                  'EGP 52,250',
                  style: font14w500.copyWith(color: const Color(0xFFFF7000)),
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    AppSVG(
                      assetName: Assets.coines,
                      color: const Color(0xFFFF7000),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: AppText(
                        S().rentPaid,
                        style: font14w400.copyWith(
                          color: const Color(0xFFFF7000),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 62.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
