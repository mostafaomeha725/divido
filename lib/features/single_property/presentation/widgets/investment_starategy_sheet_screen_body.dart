import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/investment_starategy_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class InvestmentStarategySheetScreenBody extends StatelessWidget {
  const InvestmentStarategySheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              S().investmentStrategies,
              alignment: AlignmentDirectional.center,
              style: font18w700,
            ),
            8.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 42.w),
              child: AppText(
                '',
                style: font12w500.copyWith(color: const Color(0xff8A8A8A)),
                alignment: AlignmentDirectional.center,
                overflow: TextOverflow.visible,
              ),
            ),
            24.verticalSpace,
            InvestmentStrategyCard(
              lists: [],
              isdetails: false,
              colorContainer: const Color(0xffe9f9f0),
              title: S().capitalGrowth,
              subtitle: S().capitalGrowthDesc,
              assetName: Assets.plant,
              colorImage: const Color(0xffd5f4e3),
            ),
            12.verticalSpace,
            InvestmentStrategyCard(
              lists: [],
              isdetails: false,
              colorContainer: const Color(0xffebf8ff),
              title: S().highYield,
              subtitle: S().highYieldDesc,
              assetName: Assets.coines,
              colorImage: const Color(0xffd5e9f4),
            ),
            12.verticalSpace,
            InvestmentStrategyCard(
              lists: [],
              isdetails: false,
              colorContainer: const Color(0xfffff2c5),
              title: S().balanced,
              subtitle: S().balancedDesc,
              assetName: Assets.balance,
              colorImage: const Color(0xfff9e69e),
            ),
            12.verticalSpace,
            InvestmentStrategyCard(
              lists: [],
              isdetails: false,
              colorContainer: const Color(0xfff7f1ff),
              title: S().fixNFlip,
              subtitle: S().fixNFlipDesc,
              assetName: Assets.hammer,
              colorImage: const Color(0xffdacdf8),
            ),
            32.verticalSpace,
            AppButton(
              text: S().okay,
              onPressed: () {
                GoRouter.of(context).pop();
              },
              color: const Color(0xffFF7000),
            ),
          ],
        ),
      ),
    );
  }
}
