import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Hotspot extends StatelessWidget {
  final String label;

  const Hotspot({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: AppText(
            label,
            style: TextStyle(color: Colors.white, fontSize: 12.sp),
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          width: 18.w,
          height: 18.h,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade400),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}
