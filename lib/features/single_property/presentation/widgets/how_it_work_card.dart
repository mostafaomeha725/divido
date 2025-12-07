import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HowItWorkCard extends StatelessWidget {
  const HowItWorkCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> steps = [
      {
        'title': S().step1,
        'description': S().investShare,
        'actionText': S().viewDocuments,
        'icon': Assets.certificate,
        'illustration': Assets.department,
      },
      {
        'title': S().step2,
        'description': S().monthlyIncome,
        'actionText': S().managedForYou,
        'icon': Assets.locationCheck,
        'illustration': Assets.earnMoney,
      },
      {
        'title': S().step3,
        'description': S().investmentGrowth,
        'actionText': S().valueAppreciation,
        'icon': Assets.chart,
        'illustration': Assets.investmentGrow,
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 24.w, right: 0, top: 16.h, bottom: 26.h),
      color: const Color(0xfff4f3f3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 24.w),
            child: Row(
              children: [
                Icon(
                  Icons.help_outline_rounded,
                  size: 28.sp,
                  color: Colors.black87,
                ),
                SizedBox(width: 8.w),
                Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: AppText(
                    S().howItWorks,
                    style: font22w500.copyWith(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(right: 24.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(steps.length, (index) {
                final step = steps[index];

                return Padding(
                  padding: EdgeInsets.only(
                    right: index == steps.length - 1 ? 0 : 16.w,
                  ),
                  child: Container(
                    width: 315.w,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 22.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: const Color(0xffE0E0E0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    step['title'],
                                    style: font12w700.copyWith(
                                      color: const Color(0xFFFF7000),
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  AppText(
                                    step['description'],
                                    style: font12w400.copyWith(
                                      color: Colors.black87,
                                      height: 1.4,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            SizedBox(
                              width: 55.w,
                              height: 55.w,
                              child: AppSVG(
                                assetName: step['illustration'],
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 12.h),

                        Row(
                          children: [
                            AppSVG(
                              assetName: step['icon'],
                              width: 20.w,
                              height: 20.w,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 4.h),
                                child: AppText(
                                  step['actionText'],
                                  style: font12w700.copyWith(
                                    color: const Color(0xFFFF7000),
                                    decoration: TextDecoration.underline,
                                    decorationColor: const Color(0xFFFF7000),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
