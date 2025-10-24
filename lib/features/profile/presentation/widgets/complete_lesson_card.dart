import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteLessonCard extends StatelessWidget {
  const CompleteLessonCard({super.key, this.isLesson = true});
  final bool isLesson;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11.r),
        child: Stack(
          children: [
            const AppAsset(assetName: Assets.medicalHub),
            Positioned(
              top: 12.h,
              right: 12.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 6.r,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    AppSVG(
                      assetName: isLesson
                          ? Assets.hugeiconsVideo
                          : Assets.checkmarkcircle,
                      color: const Color(0xffFF7000),
                    ),
                    SizedBox(width: 4.w),
                    AppText(
                      S().complete,
                      style: font14w700.copyWith(
                        color: const Color(0xffFF7000),
                      ),
                      textPadding: EdgeInsets.only(top: 2.h),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 16.h,
              left: 16.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    S().introToDivido,
                    style: font14w700.copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 4.h),
                  AppText(
                    S().meetTheFounders,
                    style: font12w400.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
