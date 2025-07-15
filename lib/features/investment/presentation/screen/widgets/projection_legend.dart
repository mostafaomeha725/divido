import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProjectionLegend extends StatelessWidget {
  const ProjectionLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: const BoxDecoration(
            color: Color(0xFFFF6A00),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 4.w),
        AppText(
          S().projection,
          style: font10w400.copyWith(
            color: const Color(0xFFFF6A00),
            fontSize: 10.sp,
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          width: 8.w,
          height: 8.w,
          decoration: const BoxDecoration(
            color: Color(0xFFFFC48A),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6.w),
        AppText(
          S().likelyRange,
          style: font10w400.copyWith(
            color: const Color(0xFFB1B1B1),
            fontSize: 10.sp,
          ),
        ),
      ],
    );
  }
}
