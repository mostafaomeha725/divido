import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/presentation/screen/widgets/mini_Card_with_graph.dart';
import 'package:divido/features/investment/presentation/screen/widgets/mini_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PortfolioValueCard extends StatelessWidget {
  const PortfolioValueCard({super.key});

  @override
  Widget build(BuildContext context) {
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
                        text: '20.000 ',
                        style: font32w700.copyWith(
                          color: const Color(0xff503E2B),
                        ),
                      ),
                      TextSpan(
                        text: 'EGP',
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
                  title: '100 items',
                  subtitle: S().propertiesOwned,
                  icon: Assets.building,
                ),
                SizedBox(width: 12.w),
                MiniCard(
                  title: '75%',
                  subtitle: S().occupancyRate,
                  icon: Assets.building,
                ),
              ],
            ),
            SizedBox(height: 12.h),
            MiniCardWithGraph(
              title: '75%',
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
