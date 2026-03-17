import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PropertyCardWidget extends StatelessWidget {
  final String id;
  final String image;
  final String title;
  final String location;
  final String amount;
  final String percentage;
  final bool isUp;
  final String chartAsset;

  const PropertyCardWidget({
    super.key,
    required this.id,
    required this.image,
    required this.title,
    required this.location,
    required this.amount,
    required this.percentage,
    required this.isUp,
    required this.chartAsset,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push(Routes.propertyScreen, extra: id);
      },
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: AppAsset(
                assetName: image,
                width: 56.w,
                height: 56.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title,
                    style: font14w700.copyWith(fontSize: 14.sp),
                    overflow: TextOverflow.visible,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14.sp,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 4.w),
                      AppText(
                        location,
                        style: font12w400.copyWith(
                          color: Colors.grey,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSVG(assetName: chartAsset),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    AppText(
                      amount,
                      style: font14w700.copyWith(fontSize: 16.sp),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      isUp
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      size: 14.sp,
                      color: isUp ? Colors.green : Colors.red,
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                AppText(
                  percentage,
                  style: font12w400.copyWith(
                    color: isUp ? Colors.green : Colors.red,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
            SizedBox(width: 8.w),
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(
                Icons.chevron_right,
                color: Colors.grey,
                size: 16.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
