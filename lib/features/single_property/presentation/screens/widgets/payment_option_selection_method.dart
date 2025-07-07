import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentOptionSelectionMethod extends StatelessWidget {
  final String assetName;
  final String title;
  final String subtitle;
  final bool isSelected;
  final bool isDefault;
  final VoidCallback? onTap;

  const PaymentOptionSelectionMethod({
    super.key,
    required this.assetName,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    this.isDefault = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32.w,
          height: 32.h,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(7.r),
          ),
          child: AppSVG(
            assetName: assetName,
            color: Colors.grey,
            width: 20.w,
            height: 18.h,
          ),
        ),
        SizedBox(width: 12.w),
        AppText(title, style: font14w400),
        SizedBox(width: 12.w),
        isDefault
            ? Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: AppText(subtitle, style: font12w400),
              )
            : AppText(subtitle, style: font14w400),
        const Spacer(),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 22.w,
            height: 22.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? const Color(0xFFFF6B00) : Colors.grey,
                width: 2.w,
              ),
              color: isSelected ? const Color(0xFFFF6B00) : Colors.transparent,
            ),
            child: isSelected
                ? Icon(Icons.check, color: Colors.white, size: 16.sp)
                : null,
          ),
        ),
      ],
    );
  }
}
