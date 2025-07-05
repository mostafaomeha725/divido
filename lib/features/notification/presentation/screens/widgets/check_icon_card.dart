import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckIconCard extends StatelessWidget {
  const CheckIconCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Container(
        height: 72.h,
        width: 72.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: Colors.grey.shade300, width: 2.w),
        ),
        child: Center(
          child: Icon(
            Icons.check_box_outlined,
            size: 32.sp,
            color: const Color(0xffFF7000),
          ),
        ),
      ),
    );
  }
}
