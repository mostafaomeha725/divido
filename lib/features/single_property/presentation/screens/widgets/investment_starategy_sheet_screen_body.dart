import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_starategy_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class InvestmentStarategySheetScreenBody extends StatelessWidget {
  const InvestmentStarategySheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              "Our investment strategies",
              alignment: AlignmentDirectional.center,
              style: font18w700,
            ),
            8.verticalSpace,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 42),
              child: AppText(
                "As you invest, build, and diversify your portfolio, you'll unlock more properties on your dashboard.",
                style: font12w500.copyWith(color: Color(0xff8A8A8A)),
                alignment: AlignmentDirectional.center,
                overflow: TextOverflow.visible,
              ),
            ),
            24.verticalSpace,

            InvestmentStrategyCard(
              isdetails: false,
              colorContainer: Color(0xffe9f9f0),
              title: 'Capital Growth',
              subtitle:
                  'High appreciation potential driven by market trends, infrastructure development, or premium locations.',
              assetName: Assets.plant,
              colorImage: Color(0xffd5f4e3),
            ),
            12.verticalSpace,
            InvestmentStrategyCard(
              isdetails: false,
              colorContainer: Color(0xffebf8ff),
              title: "High Yield",
              subtitle:
                  "Properties offering above-average rental income, designed to maximize cash flow.",
              assetName: Assets.coines,
              colorImage: Color(0xffd5e9f4),
            ),

            12.verticalSpace,
            InvestmentStrategyCard(
              isdetails: false,
              colorContainer: Color(0xfffff2c5),
              title: "Balanced",
              subtitle:
                  "A well-rounded approach blending consistent income, strong growth potential, and capital protection.",
              assetName: Assets.balance,
              colorImage: Color(0xfff9e69e),
            ),

            12.verticalSpace,
            InvestmentStrategyCard(
              isdetails: false,
              colorContainer: Color(0xfff7f1ff),
              title: "Fix n' Flip",

              subtitle:
                  "Buy undervalued properties, renovate, and resell for short-term profit at a higher market price.",
              assetName: Assets.hammer,
              colorImage: Color(0xffdacdf8),
            ),

            32.verticalSpace,
            AppButton(
              text: "Okay",
              onPressed: () {
                GoRouter.of(context).pop();
              },
              color: Color(0xffFF7000),
            ),
          ],
        ),
      ),
    );
  }
}
