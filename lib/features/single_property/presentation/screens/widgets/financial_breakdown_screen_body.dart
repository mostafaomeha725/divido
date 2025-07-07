import 'package:divido/features/single_property/presentation/screens/widgets/break_down_item.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/break_down_section.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinancialBreakdownScreenBody extends StatelessWidget {
  const FinancialBreakdownScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFDCDCDC), width: 1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          BreakdownSection(
            title: S().acquisitionPrice,
            amount: 'EGP 783,538',
            breakdownItems: [
              BreakdownItem(label: S().grossRent, amount: 'EGP 52,250'),
              BreakdownItem(label: S().serviceCharges, amount: '-EGP 6,300'),
              BreakdownItem(label: S().maintenance, amount: '-EGP 8,461'),
              BreakdownItem(
                label: S().netIncome,
                amount: 'EGP 37,489',
                highlight: true,
              ),
            ],
            note: S().serviceFeeNote,
          ),
          SizedBox(height: 16.h),
          BreakdownSection(
            title: S().annualIncome,
            amount: 'EGP 37,489',
            breakdownItems: [
              BreakdownItem(label: S().grossRent, amount: 'EGP 52,250'),
              BreakdownItem(label: S().serviceCharges, amount: '-EGP 6,300'),
              BreakdownItem(label: S().maintenance, amount: '-EGP 8,461'),
              BreakdownItem(
                label: S().netIncome,
                amount: 'EGP 37,489',
                highlight: true,
              ),
            ],
            note: S().estimateInfo,
          ),
        ],
      ),
    );
  }
}
