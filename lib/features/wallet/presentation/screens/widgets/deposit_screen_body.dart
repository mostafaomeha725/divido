import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/credit_card_selection.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/withdrawal_amount_widget.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DepositScreenBody extends StatelessWidget {
  const DepositScreenBody({super.key, required this.price});
  final String price;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppText(
              S().totalBalance,
              style: font16w400.copyWith(color: Color(0xff8a8a8a)),
            ),
            SizedBox(height: 16.h),

            AppText(
              price,
              style: font32w700.copyWith(color: Color(0xffFF7000)),
            ),
            SizedBox(height: 32.h),
            AppText(S().withdrawalAmount, style: font18w700),
            SizedBox(height: 8.h),
            WithdrawalAmountWidget(),
            SizedBox(height: 16.h),
            AppText(S().paymentMethod, style: font18w700),
            SizedBox(height: 18.h),

            CreditCardSelection(),
          ],
        ),
      ),
    );
  }
}
