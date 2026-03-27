import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BalanceCardRewards extends StatelessWidget {
  const BalanceCardRewards({
    super.key,
    required this.title,
    required this.subtitle,
    this.time,
    this.currencyCode = 'SAR',
  });

  final String title;
  final String subtitle;
  final String? time;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190.w,
      margin: EdgeInsets.symmetric(vertical: 4.h),
      decoration: BoxDecoration(
        color: const Color(0XFFEBEBEB),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  AppSVG(
                    assetName: Assets.rewardsblack,
                    color: Colors.black,
                    width: 20.w,
                    height: 20.h,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppText(
                          '$title $currencyCode',
                          style: font16w400,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        FittedBox(
                          child: AppText(
                            subtitle,
                            style: font10w400,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              width: 20.w,
              height: 20.w,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffFF7000),
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 10.sp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
