import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BreakdownText extends StatelessWidget {
  const BreakdownText({super.key, required this.text, required this.price});

  final String text;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(text, style: font14w500),
            AppText(
              'EGP $price',
              style: font14w700.copyWith(color: const Color(0xffFF7000)),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Row(
          children: [
            AppText(
              S().showBreakdown,
              style: font14w400.copyWith(color: const Color(0xffFF7000)),
            ),
            SizedBox(width: 4.w),
            Padding(
              padding: EdgeInsets.only(bottom: 4.h),
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 18.sp,
                color: const Color(0xffFF7000),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
