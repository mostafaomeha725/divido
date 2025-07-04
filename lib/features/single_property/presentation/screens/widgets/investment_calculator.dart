import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/amount_and_most_popular.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/details_investment_calcaulator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentCalculator extends StatelessWidget {
  const InvestmentCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppText(
            "Projected Value in 5 Years",
            alignment: AlignmentDirectional.center,
            style: font12w400.copyWith(color: const Color(0xff8A8A8A)),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText("EGP ", style: font26w400),
              AppText("6,796", style: font26w700),
              SizedBox(width: 9.w),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0x1AFF7000),
                  border: Border.all(color: const Color(0xFFFF7000)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AppText(
                  "+35.91%",
                  style: font14w500.copyWith(color: const Color(0xffFF7000)),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),

          DetailsInvestmentCalculator(),

          SizedBox(height: 24.h),
          const AmountAndMostPopular(),
        ],
      ),
    );
  }
}
