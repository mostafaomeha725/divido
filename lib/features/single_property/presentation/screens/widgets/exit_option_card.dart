import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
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
          // Header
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
              'Exit options',
              style: font14w700,
              alignment: AlignmentDirectional.center,
            ),
          ),

          Padding(
            padding: EdgeInsets.all(32.w),
            child: Column(
              children: [
                // Exit Window Option
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSVG(assetName: Assets.store),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText('Exit Window', style: font14w700),
                          SizedBox(height: 4.h),
                          AppText(
                            'Sell your shares after 1 year via our biannual exit program.',
                            style: font14w500.copyWith(
                              color: Color(0xff8A8A8A),
                            ),
                            overflow: TextOverflow.visible,
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              AppText(
                                'Explore exit options',
                                style: font14w400.copyWith(
                                  color: Color(0xffFF7000),
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                                color: Color(0xffFF7000),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                // Divider with OR
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Divider(color: Colors.grey.shade300, thickness: 1),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text('or', style: font12w400),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                // Full Property Sale
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSVG(assetName: Assets.twotone),

                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText('Full Property Sale', style: font14w700),
                          SizedBox(height: 4.h),
                          AppText(
                            'You’ll receive your payout after the property is sold.',
                            style: font14w500.copyWith(
                              color: Color(0xff8A8A8A),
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
