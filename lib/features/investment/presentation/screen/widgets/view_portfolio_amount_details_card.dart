import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/amount_and_most_popular.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ViewPortfolioAmountDetailsCard extends StatelessWidget {
  const ViewPortfolioAmountDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 16.h),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(30, 23, 16, 0.02),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: const Color(0xffDCDCDC)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: AppAsset(
                      assetName: Assets.propertyimage,
                      width: 58.w,
                      height: 58.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          S().propertyDescription,
                          style: font12w700,
                          overflow: TextOverflow.visible,
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4.w),
                            AppText(
                              'Cairo,Egypt',
                              textPadding: EdgeInsets.only(top: 2.h),
                              style: font12w400.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            S().annualIncome,
                            style: font12w400.copyWith(
                              color: const Color(0xff8A8A8A),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          AppText('EGP 58', style: font12w700),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28.w),
                        child: Row(
                          children: [
                            Container(
                              width: 1.w,
                              color: Colors.grey.shade400,
                              margin: EdgeInsets.symmetric(horizontal: 16.w),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  S().appreciation,
                                  style: font12w400.copyWith(
                                    color: const Color(0XFF8A8A8A),
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                AppText('EGP 197', style: font12w700),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Divider(color: Colors.grey.shade400),
              SizedBox(height: 8.h),
              const AmountAndMostPopular(isinvestment: false),
              SizedBox(height: 8.h),
              Divider(color: Colors.grey.shade400),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.delete_outline,
                    color: const Color(0xffFF6567),
                    size: 20.sp,
                  ),
                  SizedBox(width: 12.w),
                  AppText(
                    S().remove,
                    textPadding: EdgeInsets.only(top: 4.h),
                    style: font12w400.copyWith(color: const Color(0xffFF6567)),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
            ],
          ),
        ),
      ],
    );
  }
}
