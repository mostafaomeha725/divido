import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/investment/presentation/screen/widgets/income_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IncomeSummaryWidget extends StatefulWidget {
  const IncomeSummaryWidget({super.key});

  @override
  State<IncomeSummaryWidget> createState() => _IncomeSummaryWidgetState();
}

class _IncomeSummaryWidgetState extends State<IncomeSummaryWidget> {
  final List<String> titles = ["0 EGP", "0 EGP", "0 EGP"];
  final List<String> subtitles = [
    S().monthlyIncomee,
    S().currentRentalIncome,
    S().totalAppreciation,
  ];
  final List<String> icons = [
    Assets.monthlyIncome,
    Assets.totalRentalIncome,
    Assets.totalAppreciation,
  ];

  @override
  Widget build(BuildContext context) {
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
