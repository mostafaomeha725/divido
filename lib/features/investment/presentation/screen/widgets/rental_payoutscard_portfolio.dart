import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/investment/presentation/screen/widgets/Investment_amount_card_portfolio_listtile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RentalPayoutscardportfolio extends StatelessWidget {
  const RentalPayoutscardportfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color.fromRGBO(0, 0, 0, 0.02),
            const Color.fromRGBO(102, 102, 102, 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xfffbfafa),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            InvestmentamountcardportfolioListtile(
              title: S().totalRentReceived,
              subtitle: 'EGP 1,000',
              assetName: Assets.coines,
            ),
            InvestmentamountcardportfolioListtile(
              title: S().lastPayment,
              subtitle: 'EGP 1,000',
              assetName: Assets.coines,
              istrue: true,
            ),
            InvestmentamountcardportfolioListtile(
              title: S().nextExpectedPayment,
              subtitle: '28th Jul 25',
              assetName: Assets.calendar,
            ),
          ],
        ),
      ),
    );
  }
}
