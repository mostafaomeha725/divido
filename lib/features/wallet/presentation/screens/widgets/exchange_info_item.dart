import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExchangeInfoItem extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String description;
  final String? assetName;
  final bool istrue;

  const ExchangeInfoItem({
    super.key,
    this.icon,
    required this.title,
    required this.description,
    this.assetName,
    this.istrue = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: const Color(0xffFF7000), //
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: istrue
                ? Icon(icon, color: Colors.white, size: 22.sp)
                : AppSVG(
                    assetName: assetName!,
                    width: 24,
                    height: 24,
                    color: Colors.white,
                  ),
          ),
          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title,
                  style: font14w700.copyWith(color: Color(0xFFFF7000)),
                ),
                SizedBox(height: 4.h),
                AppText(
                  description,
                  style: font12w400.copyWith(color: Color(0xff282828)),
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
