import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsInvestmentCalculator extends StatelessWidget {
  const DetailsInvestmentCalculator({
    super.key,
    this.isSheet = false,
    this.isCongratulation = false,
    required this.projectedValue,
    required this.annualIncome,
  });

  final bool isSheet;
  final bool isCongratulation;

  final String projectedValue;
  final String annualIncome;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: isSheet ? 18.h : 34.h,
      ),
      decoration: BoxDecoration(
        color: isSheet
            ? (isCongratulation
                  ? Colors.white
                  : const Color(0xfff7f7f7))
            : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: isSheet
            ? null
            : Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(S().projectedValue, style: font14w400),
              AppText(
                "$projectedValue EGP",
                style: font16w700.copyWith(
                  color: const Color(0xff1FC16B),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppText(S().annualIncome, style: font14w400),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.info_outline,
                    size: 18.sp,
                    color: Colors.grey,
                  ),
                ],
              ),
              AppText(
                "$annualIncome EGP",
                style: font16w400.copyWith(
                  color: const Color(0xff66645E),
                ),
              ),
            ],
          ),
          if (isSheet) ...[
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    AppText(
                      S().annualAppreciation,
                      style: font14w400,
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.info_outline,
                      size: 18.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
                AppText(
                  "690 EGP",
                  style: font16w400.copyWith(
                    color: const Color(0xff66645E),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
