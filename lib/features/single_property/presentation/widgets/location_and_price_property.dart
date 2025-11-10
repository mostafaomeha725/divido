import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/widgets/tag_icon_property_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationAndPriceProperty extends StatelessWidget {
  const LocationAndPriceProperty({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: Column(
        children: [
          Center(
            child: Container(
              height: 6.h,
              width: 45.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36.r),
                color: const Color(0xffDDDFDF),
              ),
            ),
          ),
          SizedBox(height: 28.h),
          AppText('Blissful Living Studio', style: font18w500),
          SizedBox(height: 8.h),
          Row(
            children: [
              AppSVG(assetName: Assets.egypt),
              SizedBox(width: 6.w),
              AppText('Cairo, Egypt', style: font12w400),
              SizedBox(width: 16.w),
              Icon(Icons.apartment_outlined, size: 18.sp),
              SizedBox(width: 6.w),
              AppText('Apartment', style: font12w400),
            ],
          ),
          SizedBox(height: 18.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                AppText(
                  'EGP',
                  style: font12w700.copyWith(color: const Color(0xffFF7000)),
                ),
                SizedBox(width: 4.w),
                AppText(
                  '670,000',
                  style: font18w700.copyWith(color: const Color(0xffFF7000)),
                ),
                SizedBox(width: 12.w),
                AppText(
                  S().purchasePrice,
                  style: font12w500.copyWith(color: Colors.black),
                ),
              ],
            ),
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              TagIconPropertyCard(
                text: 'EGP 1,820 ',
                text2: '/sqft',
                assetName: '',
                isIcon: false,
              ),
              SizedBox(width: 6.w),
              TagIconPropertyCard(
                text2: S().investor,
                assetName: Assets.investors,
                text: '164',
              ),
              SizedBox(width: 6.w),
              TagIconPropertyCard(
                text2: S().daysLeft,
                text: '18',
                assetName: Assets.clock,
              ),
              SizedBox(width: 6.w),
            ],
          ),
        ],
      ),
    );
  }
}
