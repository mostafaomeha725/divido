import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '/core/widgets/custom_text.dart';
import 'package:divido/core/theme/styles.dart';

class HighlightCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String buttonText;
  final List<Color> gradient;
  final Color iconColor;

  const HighlightCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.gradient,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280.w,
      margin: EdgeInsets.only(right: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 26.sp),
          SizedBox(height: 12.h),
          AppText(title, style: font20w700.copyWith(color: Colors.white)),
          SizedBox(height: 4.h),
          AppText(
            description,
            // ignore: deprecated_member_use
            style: font12w400.copyWith(color: Colors.white.withOpacity(.85)),
            maxLines: 2,
          ),
          const Spacer(),
          Row(
            children: [
              AppText(
                buttonText,
                style: font14w700.copyWith(color: Colors.white),
              ),
              SizedBox(width: 6.w),
              Icon(
                Icons.arrow_forward_rounded,
                size: 18.sp,
                color: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
