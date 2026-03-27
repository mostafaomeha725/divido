import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/theme/styles.dart';

class IncomeCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String icon;

  const IncomeCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  State<IncomeCard> createState() => _IncomeCardState();
}

class _IncomeCardState extends State<IncomeCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150.w,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF2F2F2), Color(0xFFFEFEFE)],
        ),
        borderRadius: BorderRadius.circular(17.r),
      ),
      padding: EdgeInsets.all(1.11.w),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(6.w),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffFFEADA),
              ),
              child: AppSVG(
                assetName: widget.icon,
                color: const Color(0xffFF7000),
                width: 20.w,
                height: 20.h,
              ),
            ),
            SizedBox(height: 8.h),
            AppText(
              widget.title,
              style: font14w700.copyWith(color: const Color(0xff503E2B)),
            ),
            SizedBox(height: 4.h),
            FittedBox(
              child: AppText(
                widget.subtitle,
                style: font10w400.copyWith(color: const Color(0xff8A8A8A)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
