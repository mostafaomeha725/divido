import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/presentation/screen/widgets/investment_amount_card_portfolio_listtile_text.dart';
import 'package:flutter/material.dart';

class InvestmentamountcardportfolioListtile extends StatelessWidget {
  const InvestmentamountcardportfolioListtile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.assetName,
    this.istrue = false,
  });
  final String title;
  final String subtitle;
  final String assetName;
  final bool istrue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: AppText(
            title,
            style: font14w400.copyWith(color: Color(0xff8A8A8A)),
          ),
          subtitle: AppText(
            subtitle,
            style: font14w700.copyWith(color: Color(0xff141414)),
          ),
          leading: AppSVG(assetName: assetName, color: Color(0xffFF7000)),
        ),
        istrue ? InvestmentamountcardportfolioListtiletext() : SizedBox(),
      ],
    );
  }
}
