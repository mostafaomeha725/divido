import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/presentation/screen/terms_condition_portfolio_sheet_screen.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class InvestmentAmountBottomSection extends StatelessWidget {
  const InvestmentAmountBottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08), // ظل خفيف
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Investment row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(S().investmentAmount, style: font18w700),
              AppText(
                'EGP 5,000',
                style: font18w500.copyWith(color: const Color(0xff8A8A8A)),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Pay button
          AppButton(
            text: 'Pay EGP 5,000.00',
            onPressed: () {
              TermsConditionPortfolioSheetScreen.termsConditionPortfolioSheet(
                context: context,
              );
            },
            color: const Color(0xffFF7000),
          ),
        ],
      ),
    );
  }
}
