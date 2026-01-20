import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/financial_breakdown_screen_body.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinancialBreakdownScreen extends StatelessWidget {
  const FinancialBreakdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 2.w),
              child: AppSVG(assetName: Assets.coines, color: Colors.black),
            ),
            SizedBox(width: 8.w),
            AppText(S().financialBreakdown, style: font18w700),
          ],
        ),
      ),
      body: FinancialBreakdownScreenBody(),
    );
  }
}
