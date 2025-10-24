import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHomeIcon extends StatelessWidget {
  const CustomHomeIcon({
    super.key,
    required this.assetName,
    required this.text,
    this.backgroundColor,
    this.borderColor,
    this.style,
    this.isIcon = true,
    required this.text2,
  });

  final String assetName;
  final String text;
  final String text2;
  final Color? backgroundColor;
  final Color? borderColor;
  final TextStyle? style;
  final bool isIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: TextButton.icon(
        onPressed: () {},
        icon: isIcon
            ? assetName.contains('http')
                  ? AppImage(
                      imageUrl: assetName,
                      width: 15.w,
                      height: 15.h,
                    )
                  : AppSVG(assetName: assetName)
            : SizedBox(),
        label: Row(
          children: [
            AppText(
              alignment: AlignmentDirectional.center,
              text,
              style:
                  style ??
                  font14w700.copyWith(
                    color: Colors.black,
                    fontSize: 14.sp,
                  ),
            ),
            AppText(
              alignment: AlignmentDirectional.center,
              text2,
              style:
                  style ??
                  font14w400.copyWith(
                    color: Colors.black,
                    fontSize: 14.sp,
                  ),
            ),
          ],
        ),
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor ?? const Color(0xffc1d5ef),
          padding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 4.h,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
            side: BorderSide(
              color: borderColor ?? const Color(0xff0A578E),
              width: 1.w,
            ),
          ),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: Size(0.w, 0.h),
        ),
      ),
    );
  }
}
