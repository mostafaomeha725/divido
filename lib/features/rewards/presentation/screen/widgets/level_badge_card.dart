import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LevelBadgeCard extends StatelessWidget {
  const LevelBadgeCard({
    super.key,
    required this.assetName,
    required this.level,
    required this.subtitle,
    required this.borderColor,
    required this.borderAll,
    required this.backGround,
    this.onTap,
  });

  final String assetName;
  final String level;
  final String subtitle;
  final Color borderColor;
  final Color borderAll;
  final Color backGround;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 8.w),
      decoration: BoxDecoration(
        color: backGround,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: borderAll),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Column(
          children: [
            AppAsset(assetName: assetName),
            SizedBox(height: 8.h),
            AppText(
              level,
              style: font14w700.copyWith(fontSize: 14.sp),
              alignment: AlignmentDirectional.center,
            ),
            AppText(
              subtitle,
              style: font12w400.copyWith(
                fontSize: 12.sp,
                color: const Color(0xff8A8A8A),
              ),
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 12.h),
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.info_outline, color: borderColor, size: 16.sp),
                    SizedBox(width: 6.w),
                    AppText(
                      S().info,
                      style: font10w400.copyWith(
                        fontSize: 10.sp,
                        color: borderColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
