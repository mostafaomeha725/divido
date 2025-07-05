import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoItemPropertyCard extends StatelessWidget {
  final String title;
  final String value;
  final String assetName;

  const InfoItemPropertyCard({
    super.key,
    required this.title,
    required this.value,
    required this.assetName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34.w,
          height: 34.h,
          decoration: BoxDecoration(
            color: const Color(0xffefeff0),
            borderRadius: BorderRadius.all(Radius.circular(12.r)),
          ),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: AppSVG(assetName: assetName),
          ),
        ),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(title, style: font10w400),
            SizedBox(height: 6.h),
            AppText(value, style: font12w700),
          ],
        ),
      ],
    );
  }
}
