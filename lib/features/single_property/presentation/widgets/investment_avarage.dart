import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentAverage extends StatelessWidget {
  const InvestmentAverage({
    super.key,
    required this.assetName,
    required this.title,
    required this.subtitle,
  });

  final String assetName;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          Row(
            children: [
              AppSVG(assetName: assetName),
              SizedBox(width: 8.w),
              AppText(
                title,
                style: font14w700.copyWith(color: const Color(0xffFF7000)),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              AppSVG(assetName: assetName, color: Colors.white),
              SizedBox(width: 8.w),
              AppText(
                subtitle,
                style: font14w500.copyWith(color: const Color(0xff8A8A8A)),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(color: const Color(0xffDCDCDC)),
        ],
      ),
    );
  }
}
