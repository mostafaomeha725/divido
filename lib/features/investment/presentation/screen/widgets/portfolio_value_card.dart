import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/data/model/portfolio_response.dart';
import 'package:divido/features/investment/presentation/screen/widgets/mini_Card_with_graph.dart';
import 'package:divido/features/investment/presentation/screen/widgets/mini_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PortfolioValueCard extends StatelessWidget {
  const PortfolioValueCard({super.key, this.portfolioData, this.onTap});

  final PortfolioData? portfolioData;
  final VoidCallback? onTap;

  static String _formatNumber(int value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    }
    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(0)}K';
    }
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    final currency = portfolioData?.currencyCode ?? 'EGP';
    final propertiesOwned = portfolioData?.propertiesOwned ?? 100;
    final occupancyRate = portfolioData?.occupancyRate ?? 75;
    final totalAppreciation = portfolioData?.totalAppreciation ?? 0;

    return Container(
      color: const Color(0xfffff7ef),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: const Color(0xC2EBEBEB),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xffFFEADA),
                  ),
                  child: AppSVG(assetName: Assets.portfolioValue),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${_formatNumber(portfolioData?.totalInvestment ?? 20000)} ',
                        style: font32w700.copyWith(
                          color: const Color(0xff503E2B),
                        ),
                      ),
                      TextSpan(
                        text: currency,
                        style: font26w700.copyWith(
                          color: const Color(0xff503E2B),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 26.h),
            AppText(S().portfolioValue, style: font22w700),
            SizedBox(height: 30.h),
            Row(
              children: [
                MiniCard(
                  title: '$propertiesOwned items',
                  subtitle: S().propertiesOwned,
                  icon: Assets.building,
                  onTap: onTap,
                ),
                SizedBox(width: 12.w),
                MiniCard(
                  title: '$occupancyRate%',
                  subtitle: S().occupancyRate,
                  icon: Assets.building,
                ),
              ],
            ),
            SizedBox(height: 12.h),
            MiniCardWithGraph(
              title: '$totalAppreciation%',
              subtitle: S().totalAppreciation,
              icon: Assets.building,
              imagePath: Assets.graphup,
            ),
          ],
        ),
      ),
    );
  }
}
