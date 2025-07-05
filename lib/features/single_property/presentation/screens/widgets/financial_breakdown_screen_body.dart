import 'package:divido/features/single_property/presentation/screens/widgets/break_down_section.dart';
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
            title: 'Acquisition Price',
            amount: 'EGP 783,538',
            breakdownItems: const [
              BreakdownItem(label: 'Gross Rent', amount: 'EGP 52,250'),
              BreakdownItem(label: 'Service Charges', amount: '-EGP 6,300'),
              BreakdownItem(label: 'Maintenance', amount: '-EGP 8,461'),
              BreakdownItem(
                label: 'Net income',
                amount: 'EGP 37,489',
                highlight: true,
              ),
            ],
            note: "Includes Divido’s 1.5% service fee",
          ),
          SizedBox(height: 16.h),
          BreakdownSection(
            title: 'Annual Income',
            amount: 'EGP 37,489',
            breakdownItems: const [
              BreakdownItem(label: 'Gross rent', amount: 'EGP 52,250'),
              BreakdownItem(label: 'Service charges', amount: '-EGP 6,300'),
              BreakdownItem(label: 'Maintenance', amount: '-EGP 8,461'),
              BreakdownItem(
                label: 'Net income',
                amount: 'EGP 37,489',
                highlight: true,
              ),
            ],
            note: "This is an estimate for the 1st year of ownership.",
          ),
        ],
      ),
    );
  }
}

class BreakdownItem {
  final String label;
  final String amount;
  final bool highlight;

  const BreakdownItem({
    required this.label,
    required this.amount,
    this.highlight = false,
  });
}
