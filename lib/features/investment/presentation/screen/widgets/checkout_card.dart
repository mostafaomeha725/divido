import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutCard extends StatelessWidget {
  const CheckoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: AppAsset(
              assetName: Assets.propertyimage,
              width: 58.w,
              height: 58.w,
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
                    AppText(
                      S().investmentAmount,
                      style: font10w400.copyWith(
                        color: const Color(0xff8A8A8A),
                      ),
                    ),
                    const Spacer(),
                    AppText('EGP 1,250', style: font10w700),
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
