import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TipsImageId extends StatelessWidget {
  const TipsImageId({super.key, required this.assetsName, required this.text});

  final String assetsName;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xffefeff0),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: AppSVG(assetName: assetsName),
        ),
        SizedBox(height: 8.h),
        AppText(
          text,
          style: font14w400.copyWith(
            color: const Color(0xff8A8A8A),
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}
