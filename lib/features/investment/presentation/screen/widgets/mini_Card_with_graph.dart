import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MiniCardWithGraph extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final String imagePath;

  const MiniCardWithGraph({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xffFFEADA),
                ),
                child: AppSVG(
                  assetName: icon,
                  color: const Color(0xffFF7000),
                  width: 20.w,
                  height: 20.h,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: Colors.grey,
                  fontFamily: 'Poppins',
                ),
              ),
              SizedBox(height: 12.h),
            ],
          ),
          AppSVG(
            assetName: imagePath,
            width: 50.w,
            height: 30.h,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
