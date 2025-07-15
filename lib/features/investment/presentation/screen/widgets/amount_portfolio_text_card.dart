import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AmountportfolioTextCard extends StatelessWidget {
  const AmountportfolioTextCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(S().annualizedReturn, style: font16w400),
            AppText("10.63%", style: font14w700),
          ],
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(S().currentValuation, style: font14w400),
            AppText("EGP 3,600,000", style: font14w700),
          ],
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(S().currentRentalIncome, style: font14w400),
            AppText("EGP 25,000/month", style: font14w700),
          ],
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(S().totalRentPaid, style: font14w400),
            AppText("EGP 61,930", style: font14w700),
          ],
        ),
      ],
    );
  }
}
