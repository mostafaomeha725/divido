import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeatureProfile extends StatelessWidget {
  const FeatureProfile({
    super.key,
    required this.assetName,
    required this.title,
    this.onTap,
  });

  final String assetName;
  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 14.h),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: const BoxDecoration(
                    color: Color(0x1F787880),
                    shape: BoxShape.circle,
                  ),
                  child: AppSVG(
                    assetName: assetName,
                    width: 24.w,
                    height: 24.h,
                    color: const Color(0xffFF7000),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 12.w, right: 12.w),
                  child: AppText(title, style: font16w600),
                ),
              ],
            ),
            Icon(Icons.chevron_right_outlined, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
