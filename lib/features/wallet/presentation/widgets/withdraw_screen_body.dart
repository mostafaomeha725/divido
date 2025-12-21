import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/wallet/presentation/widgets/select_credit_card.dart';
import 'package:divido/features/wallet/presentation/widgets/withdrawal_amount_widget.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class WithdrawScreenBody extends StatelessWidget {
  const WithdrawScreenBody({super.key, required this.price});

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
              style: font16w400.copyWith(color: const Color(0xff8a8a8a)),
            ),
            SizedBox(height: 16.h),
            AppText(
              price,
              style: font32w700.copyWith(color: const Color(0xffFF7000)),
            ),
            SizedBox(height: 32.h),
            WithdrawalAmountWidget(
              onSelect: (amount) {
                print(amount);
              },
            ),
            SizedBox(height: 14.h),
            AppText(S().chooseCard, style: font18w400),
            SizedBox(height: 12.h),
            SelectCreditCard(),
            SizedBox(height: 14.h),
            ButtonLeftIcon.icon(
              width: double.infinity,
              borderColor: const Color(0XFF8A8A8A),
              onPressed: () {
                GoRouter.of(context).push(Routes.addNewBankScreen);
              },
              text: S().addNewBank,
              textColor: const Color(0XFF8A8A8A),
              textSize: 14.sp,
              textWeight: FontWeight.w400,
              color: Colors.white,
              height: 48.h,
              child: Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: const Icon(
                  Icons.add,
                  color: Color(0XFF8A8A8A),
                  size: 16,
                ),
              ),
            ),
            SizedBox(height: 84.h),
            AppButton(
              text: S().confirm,
              onPressed: () {
                GoRouter.of(context).push(Routes.currencyScreen);
              },
              color: const Color(0xffFF7000),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
