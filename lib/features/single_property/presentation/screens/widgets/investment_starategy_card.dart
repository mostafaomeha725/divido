import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentStrategyCard extends StatelessWidget {
  const InvestmentStrategyCard({
    super.key,
    this.isdetails = true,
    required this.title,
    required this.subtitle,
    required this.assetName,
    required this.colorImage,
    required this.colorContainer,
  });

  final bool isdetails;
  final String title;
  final String subtitle;
  final String assetName;
  final Color colorImage;
  final Color colorContainer;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: isdetails
          ? EdgeInsets.symmetric(horizontal: 21.w)
          : EdgeInsets.zero,
      padding: EdgeInsets.only(
        top: isdetails ? 25.h : 12.h,
        right: isdetails ? 13.w : 22.w,
        left: isdetails ? 25.w : 22.w,
        bottom: isdetails ? 45.h : 12.h,
      ),
      decoration: BoxDecoration(
        color: colorContainer,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xffffeada)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(title, style: font14w700),
                    SizedBox(height: 8.h),
                    AppText(
                      subtitle,
                      style: font12w500,
                      overflow: TextOverflow.visible,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: colorImage,
                  shape: BoxShape.circle,
                ),
                child: AppSVG(assetName: assetName, width: 43.w, height: 43.h),
              ),
            ],
          ),
          if (isdetails)
            Column(
              children: [
                SizedBox(height: 20.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 24.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 9.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(S().highOccupancy, style: font14w700),
                            SizedBox(height: 4.h),
                            AppText(
                              S().occupancyDesc,
                              style: font14w500.copyWith(
                                color: const Color(0xff8A8A8A),
                              ),
                              overflow: TextOverflow.visible,
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 24.h, color: const Color(0xFFDCDCDC)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(S().highEndAmenities, style: font14w700),
                          SizedBox(height: 4.h),
                          AppText(
                            S().amenitiesDesc,
                            style: font14w500.copyWith(
                              color: const Color(0xff8A8A8A),
                            ),
                            overflow: TextOverflow.visible,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
