import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/widgets/line_price_property_card.dart';
import 'package:divido/features/investment/presentation/screen/terms_condition_portfolio_sheet_screen.dart';
import 'package:divido/features/investment/presentation/screen/widgets/classification_card.dart';
import 'package:divido/features/single_property/presentation/widgets/recent_investors_banner.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ViewPortfolioAmountDetailsBottomCard extends StatelessWidget {
  const ViewPortfolioAmountDetailsBottomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32.r),
          bottomRight: Radius.circular(32.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        children: [
          Column(
            children: [
              const RecentInvestorsBanner(investorCount: 0),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AppText(S().investToUnlock, style: font12w500),
                      SizedBox(width: 6.w),
                      const ClassificationCard(),
                    ],
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey,
                    size: 16.sp,
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              const LinePricePropertyCard(
                funded: '50% Funded',
                percentageFunded: 50,
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(S().total, style: font18w700),
                  AppText(
                    'EGP 5,000',
                    style: font18w500.copyWith(
                      color: const Color(0XFF8A8A8A),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              AppButton(
                text: S().confirm,
                onPressed: () {
                  TermsConditionPortfolioSheetScreen.termsConditionPortfolioSheet(
                    context: context,
                  );
                },
                color: const Color(0xffFF7000),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
