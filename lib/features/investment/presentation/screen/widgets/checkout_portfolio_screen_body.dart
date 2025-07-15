import 'package:divido/features/investment/presentation/screen/widgets/checkout_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/investment_amount_bottom_section.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/payment_method_section_default.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckoutPortfolioScreenBody extends StatelessWidget {
  const CheckoutPortfolioScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              ...List.generate(5, (index) => const CheckoutCard()),
              const PaymentMethodSectionDefault(istrue: false),
              SizedBox(height: 140.h),
            ],
          ),
        ),
        const Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: InvestmentAmountBottomSection(),
        ),
      ],
    );
  }
}
