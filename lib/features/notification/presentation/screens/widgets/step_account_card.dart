import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/notification/presentation/screens/widgets/step_account_card_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StepAccountCard extends StatelessWidget {
  const StepAccountCard({
    super.key,
    required this.isActive,
    required this.title,
    required this.subtitle,
    this.time,
  });

  final bool isActive;
  final String title;
  final String subtitle;
  final String? time;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFfff1e5) : const Color(0xfff6f6fe),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isActive ? const Color(0x1AF89939) : const Color(0x1F787880),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            StepAccountCardText(title: title, subtitle: subtitle),
            isActive
                ? Container(
                    margin: EdgeInsets.symmetric(vertical: 16.h),
                    width: 28.w,
                    height: 28.w,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffFF7000),
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 18.sp),
                  )
                : Row(
                    children: [
                      AppSVG(
                        assetName: Assets.clock,
                        color: const Color(0xffFF7000),
                      ),
                      SizedBox(width: 6.w),
                      AppText(
                        time ?? "",
                        style: font14w400.copyWith(
                          color: const Color(0xffFF7000),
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
