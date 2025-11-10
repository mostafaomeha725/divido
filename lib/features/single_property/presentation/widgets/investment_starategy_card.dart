import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/data/models/single_property_response.dart';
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
    required this.lists,
  });

  final bool isdetails;
  final String title;
  final String subtitle;
  final String assetName;
  final Color colorImage;
  final Color colorContainer;
  final List<PropertyStrategyList> lists;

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
        color: colorImage,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colorImage.withValues(alpha: 0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
                child: AppImage(
                  imageUrl: assetName,
                  width: 43.w,
                  height: 43.h,
                ),
              ),
            ],
          ),
          20.verticalSpace,
          if (isdetails)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                // vertical: 5.h,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: ListView.separated(
                itemBuilder: (context, index) {
                  final data = lists[index];

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(data.title, style: font14w700),
                      SizedBox(height: 4.h),
                      AppText(
                        data.description,
                        style: font14w500.copyWith(
                          color: const Color(0xff8A8A8A),
                        ),
                        overflow: TextOverflow.visible,
                      ),
                    ],
                  );
                },

                separatorBuilder: (context, index) {
                  return Divider(
                    height: 20.h,
                    color: const Color(0xFFDCDCDC),
                  );
                },
                itemCount: lists.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
              ),
            ),
        ],
      ),
    );
  }
}
