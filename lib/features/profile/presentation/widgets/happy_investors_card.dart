import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HappyInvestorsCard extends StatelessWidget {
  final int? investorsCount;

  const HappyInvestorsCard({super.key, this.investorsCount});

  @override
  Widget build(BuildContext context) {
    final countText = investorsCount != null
        ? '$investorsCount ${S().happyInvestors}'
        : S().happyInvestors;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 18.h),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: const Color(0xFFFF8A00).withOpacity(0.1),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xffFF7000), width: 1.5.w),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: const BoxDecoration(
                color: Color(0xffFF7000),
                shape: BoxShape.circle,
              ),
              child: AppSVG(assetName: Assets.usergroup),
            ),

            SizedBox(width: 14.w),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(S().communityGrowth, style: font12w400),
                SizedBox(height: 4.h),
                AppText(countText, style: font16w700),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
