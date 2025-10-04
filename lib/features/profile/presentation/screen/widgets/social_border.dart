import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialBorder extends StatelessWidget {
  const SocialBorder({super.key, required this.assetName});
  final String assetName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffE9E9E9)),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: EdgeInsets.all(8.r),
        child: AppSVG(assetName: assetName, width: 24.w, height: 24.h),
      ),
    );
  }
}
