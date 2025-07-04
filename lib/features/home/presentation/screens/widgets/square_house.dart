import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SquareHouse extends StatelessWidget {
  const SquareHouse({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Center(
          child: Transform.rotate(
            angle: -0.785398,
            child: Container(
              width: 120.w,
              height: 130.h,
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(32.r),
              ),
            ),
          ),
        ),
        AppSVG(assetName: Assets.house, height: 120.h),
      ],
    );
  }
}
