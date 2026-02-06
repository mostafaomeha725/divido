import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/investment/data/model/portfolio_response.dart';
import 'package:divido/features/investment/presentation/screen/widgets/income_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IncomeSummaryWidget extends StatelessWidget {
  const IncomeSummaryWidget({super.key, this.portfolioData});

  final PortfolioData? portfolioData;

  @override
  Widget build(BuildContext context) {
    final currency = portfolioData?.currencyCode ?? 'EGP';
    final titles = [
      '${portfolioData?.monthlyIncome ?? 0} $currency',
      '${portfolioData?.totalRentalIncome ?? 0} $currency',
      '${portfolioData?.totalAppreciation ?? 0} $currency',
    ];
    final subtitles = [
      S().monthlyIncomee,
      S().currentRentalIncome,
      S().totalAppreciation,
    ];
    final icons = [
      Assets.monthlyIncome,
      Assets.totalRentalIncome,
      Assets.totalAppreciation,
    ];

    return SizedBox(
      height: 120.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: titles.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          return IncomeCard(
            title: titles[index],
            subtitle: subtitles[index],
            icon: icons[index],
          );
        },
      ),
    );
  }
}
