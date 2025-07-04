import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsInvestmentCalculator extends StatelessWidget {
  const DetailsInvestmentCalculator({
    super.key,
    this.isSheet = false,
    this.isCongratulation = false,
  });
  final bool isSheet;
  final bool isCongratulation;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: isSheet ? 18 : 34,
      ),
      decoration: BoxDecoration(
        color: isSheet
            ? (isCongratulation ? Colors.white : const Color(0xfff7f7f7))
            : Colors.white,

        borderRadius: BorderRadius.circular(16),
        border: isSheet ? null : Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText("Projected Value in 5 Years", style: font14w400),
              AppText(
                "6,889EGP",
                style: font16w700.copyWith(color: const Color(0xff1FC16B)),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AppText("Annual Income", style: font14w400),
                  SizedBox(width: 8.w),
                  const Icon(Icons.info_outline, size: 18, color: Colors.grey),
                ],
              ),
              AppText(
                "240 EGP",
                style: font16w400.copyWith(color: const Color(0xff66645E)),
              ),
            ],
          ),
          isSheet
              ? Column(
                  children: [
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            AppText("Annual Appreciation", style: font14w400),
                            SizedBox(width: 8.w),
                            const Icon(
                              Icons.info_outline,
                              size: 18,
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
                )
              : SizedBox(),
        ],
      ),
    );
  }
}
