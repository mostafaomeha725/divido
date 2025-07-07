import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/investment_amount_successful_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/amount_and_most_popular.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/details_investment_calcaulator.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/payment_method_section_default.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentAmountSheetScreenBody extends StatelessWidget {
  const InvestmentAmountSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              S().amount,
              style: font16w400,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),
            const AmountAndMostPopular(),
            SizedBox(height: 22.h),
            const DetailsInvestmentCalculator(isSheet: true),
            SizedBox(height: 36.h),
            const PaymentMethodSectionDefault(),
            AppButton(
              text: S().investNow,
              onPressed: () {
                InvestmentAmountSuccessfulSheetScreen.investmentAmountSuccessfulSheetScreen(
                  context: context,
                );
              },
              color: const Color(0XFFFF7000),
            ),
          ],
        ),
      ),
    );
  }
}
