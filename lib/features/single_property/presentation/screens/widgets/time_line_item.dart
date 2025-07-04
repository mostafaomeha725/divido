import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/dotter_line_painter.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/solid_line_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimelineItem extends StatelessWidget {
  final String title;
  final String date;
  final String description;
  final bool isActive;
  final bool showLine; // ← متغير جديد
  final String? badge;

  const TimelineItem({
    super.key,
    required this.title,
    required this.date,
    required this.description,
    this.isActive = false,
    this.showLine = true, // ← القيمة الافتراضية
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? Colors.transparent : Color(0xffDCDCDC),
                border: Border.all(
                  color: isActive ? Colors.orange : Color(0xffDCDCDC),
                  width: 2.w,
                ),
              ),
              child: Container(
                width: 10.w,
                height: 10.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? Color(0xffFF7000) : Color(0xff8E8C84),
                ),
              ),
            ),
            SizedBox(height: 6),
            if (showLine)
              CustomPaint(
                painter: isActive
                    ? DottedLinePainter(color: Color(0xffFF7000))
                    : SolidLinePainter(color: Colors.grey.withOpacity(0.4)),
                child: SizedBox(height: 120.h, width: 2.w),
              ),
          ],
        ),
        SizedBox(width: 12.w),
        // النصوص
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(title, style: font14w700),
              AppText(
                date,
                style: font14w500.copyWith(color: Color(0xff8A8A8A)),
              ),
              SizedBox(height: 10.h),
              if (badge != null)
                Container(
                  margin: EdgeInsets.only(bottom: 4.h),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 179, 102, 0.2),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppSVG(assetName: Assets.safety, width: 15, height: 15),
                      SizedBox(width: 8.w),
                      AppText(
                        badge!,
                        style: font10w500.copyWith(color: Color(0xffFF7000)),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.info_outline_rounded,
                        color: Color(0xffFF7000),
                        size: 9,
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 8.w),

              AppText(
                description,
                style: font14w500,
                overflow: TextOverflow.visible,
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ],
    );
  }
}
