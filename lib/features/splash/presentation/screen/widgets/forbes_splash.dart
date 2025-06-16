import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForbesSplash extends StatelessWidget {
  const ForbesSplash({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppText(
          'Trusted By',
          style: font18w500,
          alignment: AlignmentDirectional.center,
        ),
        SizedBox(height: 16.h),
        AppSVG(assetName: Assets.forbes),
      ],
    );
  }
}
