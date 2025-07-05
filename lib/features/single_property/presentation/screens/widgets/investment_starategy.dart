import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentStarategy extends StatelessWidget {
  const InvestmentStarategy({
    super.key,
    required this.assetName,
    required this.title,
    this.icon,
    this.onTap,
  });
  final String assetName;
  final String title;
  final IconData? icon;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        margin: EdgeInsets.symmetric(horizontal: 21, vertical: 11),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Color(0xffDCDCDC)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                AppSVG(assetName: assetName),
                SizedBox(width: 10.w),
                AppText(title, style: font14w500),
              ],
            ),
            Icon(icon ?? Icons.arrow_forward_ios, size: 18.sp),
          ],
        ),
      ),
    );
  }
}
