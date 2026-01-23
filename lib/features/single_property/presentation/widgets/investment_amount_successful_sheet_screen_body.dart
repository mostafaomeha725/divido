import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/widgets/details_investment_calcaulator.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class InvestmentAmountSuccessfulSheetScreenBody
    extends StatelessWidget {
  const InvestmentAmountSuccessfulSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppSVG(assetName: Assets.success),
            SizedBox(height: 24.h),
            AppText(
              S().congratulations,
              style: font18w700,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 4.h),
            AppText(
              S().investmentPlaced,
              style: font14w400.copyWith(
                color: const Color(0xff8A8A8A),
              ),
              maxLines: 3,
              textAlign: TextAlign.center,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),
            DetailsInvestmentCalculator(
              isSheet: true,
              isCongratulation: true,
              projectedValue: '-1',
              annualIncome: '-1',
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 20.h,
              ),
              decoration: BoxDecoration(
                color: const Color(0xfff7f7f7),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 18.sp,
                    color: Colors.black54,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: AppText(
                      S().transactionCompleteTime,
                      style: font14w400,
                      maxLines: null,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 36.h),
            AppButton(
              text: S().viewProperties,
              onPressed: () {
                GoRouter.of(context).pop();
              },
              color: const Color(0XFFFF7000),
            ),
          ],
        ),
      ),
    );
  }
}
