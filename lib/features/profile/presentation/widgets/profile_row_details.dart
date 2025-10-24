import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileRowDetails extends StatelessWidget {
  final String icon;
  final String title;
  final String value;
  final void Function()? onTap;

  const ProfileRowDetails({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppSVG(
                    assetName: icon,
                    width: 24.w,
                    height: 24.h,
                    color: const Color(0xffFF7000),
                  ),
                  AppText(
                    title,
                    style: font14w700,
                    textPadding: EdgeInsets.only(left: 12.w),
                  ),
                ],
              ),
              GestureDetector(
                onTap: onTap,
                child: Row(
                  children: [
                    AppText(
                      S().update,
                      textPadding: EdgeInsets.only(top: 4.h),
                      style: font12w500.copyWith(
                        color: const Color(0xff8A8A8A),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: const Color(0xff8A8A8A),
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 24.w, height: 24.h),
              AppText(
                value,
                style: font14w400,
                textPadding: EdgeInsets.only(left: 12.w),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
