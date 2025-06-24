import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconSplash extends StatelessWidget {
  const IconSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSVG(assetName: Assets.icon),
          SizedBox(height: 32.h),
          SizedBox(
            width: 15.w,
            height: 15.h,
            child: CircularProgressIndicator(
              color: Color(0xFF737373),
              strokeWidth: 3,
            ),
          ),
        ],
      ),
    );
  }
}
