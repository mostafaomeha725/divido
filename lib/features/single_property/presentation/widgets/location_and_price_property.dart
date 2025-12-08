import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/widgets/tag_icon_property_card.dart';
import 'package:divido/features/single_property/data/models/single_property_response.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationAndPriceProperty extends StatelessWidget {
  final SingleProperty property;

  const LocationAndPriceProperty({super.key, required this.property});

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

          AppText(property.title, style: font18w500),
          SizedBox(height: 8.h),

          Row(
            children: [
              AppSVG(assetName: Assets.egypt),
              SizedBox(width: 6.w),
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: AppText(
                  '${property.region.title}, ${property.country.title}',
                  style: font12w400,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 12.w),

              Icon(Icons.apartment_outlined, size: 18.sp),
              SizedBox(width: 4.w),
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: AppText(property.type.title, style: font12w400),
              ),

              SizedBox(width: 10.w),
            ],
          ),

          SizedBox(height: 6.h),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Wrap(
              spacing: 12.w,
              runSpacing: 4.h,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bed_outlined, size: 16.sp),
                    SizedBox(width: 4.w),
                    Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: AppText(
                        '${property.beds} Beds',
                        style: font12w400,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bathtub_outlined, size: 16.sp),
                    SizedBox(width: 4.w),
                    Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: AppText(
                        '${property.bathrooms} Baths',
                        style: font12w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 18.h),

          Align(
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                AppText(
                  'EGP', // TODO: currency
                  style: font12w700.copyWith(color: const Color(0xffFF7000)),
                ),
                SizedBox(width: 4.w),
                AppText(
                  property.totalPrice.toString(),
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
                text: 'EGP ${property.sharePrice.toString()} ',
                text2: '/sqft',
                assetName: '',
                isIcon: false,
              ),
              SizedBox(width: 6.w),
              TagIconPropertyCard(
                text2: S().investor,
                assetName: Assets.investors,
                text: '${property.investorCount} ',
              ),
              SizedBox(width: 6.w),
              TagIconPropertyCard(
                text2: S().daysLeft,
                text: '${property.daysLeft} ',
                assetName: Assets.clock,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
