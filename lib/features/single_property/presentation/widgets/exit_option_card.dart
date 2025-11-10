import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExitOptionsCard extends StatelessWidget {
  const ExitOptionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: AppText(
              S().exitOptions,
              style: font14w700,
              alignment: AlignmentDirectional.center,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(32.w),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSVG(assetName: Assets.store),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(S().exitWindow, style: font14w700),
                          SizedBox(height: 4.h),
                          AppText(
                            S().exitWindowDesc,
                            style: font14w500.copyWith(
                              color: const Color(0xff8A8A8A),
                            ),
                            overflow: TextOverflow.visible,
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              AppText(
                                S().exploreExitOptions,
                                style: font14w400.copyWith(
                                  color: const Color(0xffFF7000),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 14.sp,
                                color: const Color(0xffFF7000),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Divider(color: Colors.grey.shade300, thickness: 1.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(S().or, style: font12w400),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSVG(assetName: Assets.twotone),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(S().fullPropertySale, style: font14w700),
                          SizedBox(height: 4.h),
                          AppText(
                            S().fullSaleDesc,
                            style: font14w500.copyWith(
                              color: const Color(0xff8A8A8A),
                            ),
                            overflow: TextOverflow.visible,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
