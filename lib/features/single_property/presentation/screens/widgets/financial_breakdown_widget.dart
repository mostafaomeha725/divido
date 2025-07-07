import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/break_down_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class FinancialBreakdownWidget extends StatelessWidget {
  const FinancialBreakdownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(Routes.financialBreakdownScreen);
      },
      child: Column(
        children: [
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                AppSVG(assetName: Assets.coines, color: Colors.black),
                SizedBox(width: 8.w),
                AppText(S().financialBreakdown, style: font18w700),
              ],
            ),
          ),
          SizedBox(height: 4.h),
          Container(
            margin: EdgeInsets.all(16.w),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: Color(0xffDCDCDC)),
            ),
            child: Column(
              children: [
                SizedBox(height: 12.h),
                BreakdownText(text: S().acquisitionPrice, price: 783.538),
                Divider(color: Color(0xffDCDCDC)),
                SizedBox(height: 12.h),
                BreakdownText(text: S().annualIncome, price: 783.538),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
