import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconMainNavigationScreen extends StatelessWidget {
  const IconMainNavigationScreen({super.key, required this.assetName});
  final String assetName;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 4.h),

        AppSVG(assetName: assetName),
        SizedBox(height: 8.h),
      ],
    );
  }
}
