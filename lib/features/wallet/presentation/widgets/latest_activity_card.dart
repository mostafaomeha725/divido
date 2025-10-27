import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/app_date_time.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LatestActivityCard extends StatelessWidget {
  const LatestActivityCard({
    super.key,
    this.isDeposit = true,
    required this.amount,
    required this.date,
    required this.type,
  });

  final bool isDeposit;
  final String amount;
  final String date;
  final String type;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: Colors.white),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 25.w,
          vertical: 14.h,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: isDeposit
                        ? Color(0x1A1FC16B)
                        : Color(0xfffaeaea),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: AppSVG(
                    assetName: isDeposit
                        ? Assets.arrowup
                        : Assets.arrowDown,
                  ),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      type,
                      // isDeposit ? S().deposit : S().withdrawal,
                      style: font16w400,
                    ),
                    AppText(
                      S().completed,
                      style: font10w400.copyWith(
                        color: Color(0xff8A8A8A),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(width: 14.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppText(
                  '${amount}EGP',
                  style: font16w700.copyWith(
                    color: isDeposit
                        ? Colors.green
                        : Color(0xffD00416),
                  ),
                ),
                AppText(
                  AppDateTime.utcToLocalDateOnly(date),
                  style: font12w400.copyWith(
                    color: Color(0xff8A8A8A),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
