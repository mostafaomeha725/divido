import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/details_investment_calcaulator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentAmountSuccessfulSheetScreenBody extends StatelessWidget {
  const InvestmentAmountSuccessfulSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppSVG(assetName: Assets.success),

            SizedBox(height: 24.h),
            AppText(
              'Congratulations!',
              style: font18w700,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 4.h),
            AppText(
              'Your investment has been placed successfully.  You can now track its performance.',
              style: font14w400.copyWith(color: Color(0xff8A8A8A)),
              maxLines: 3,
              textAlign: TextAlign.center,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),

            DetailsInvestmentCalculator(isSheet: true, isCongratulation: true),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: const Color(0xfff7f7f7),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 18,
                    color: Colors.black54,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: AppText(
                      'Your transaction will be completed in ~4 days',
                      style: font14w400,
                      maxLines: null,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 36),
            AppButton(
              text: 'View Properties',
              onPressed: () {},
              color: const Color(0XFFFF7000),
            ),
          ],
        ),
      ),
    );
  }
}
