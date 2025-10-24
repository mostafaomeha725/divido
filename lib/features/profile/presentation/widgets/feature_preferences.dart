import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeaturePreferences extends StatelessWidget {
  const FeaturePreferences({
    super.key,
    required this.assetName,
    required this.title,
    this.onTap,
    this.subtitle,
    this.ispreferences = true,
  });

  final String assetName;
  final String title;
  final void Function()? onTap;
  final String? subtitle;
  final bool ispreferences;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 5.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: Colors.grey.shade200,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: GestureDetector(
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppSVG(
                    assetName: assetName,
                    width: 24.w,
                    height: 24.h,
                    color: const Color(0xffFF7000),
                  ),
                  SizedBox(width: 12.w),
                  AppText(title, style: font16w600),
                ],
              ),
              Row(
                children: [
                  ispreferences
                      ? AppText(
                          subtitle!,
                          style: font12w500.copyWith(
                            color: const Color(0xff8A8A8A),
                          ),
                          textPadding: EdgeInsets.only(top: 2.h),
                        )
                      : SizedBox.shrink(),
                  Icon(Icons.chevron_right_outlined, size: 20.sp),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
