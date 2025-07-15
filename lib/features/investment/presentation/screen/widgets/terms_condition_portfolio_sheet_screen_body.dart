import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class TermsConditionPortfolioSheetScreenBody extends StatelessWidget {
  const TermsConditionPortfolioSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            S.of(context).termsAndConditions,
            style: font18w700,
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 12.h),
          AppText(
            S().investmentNote,
            style: font12w400.copyWith(color: const Color(0xFF8A8A8A)),
            overflow: TextOverflow.visible,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          AppButton(
            text: S().iAgree,
            onPressed: () =>
                GoRouter.of(context).push(Routes.checkoutPortofolioScreen),
            color: const Color(0xFFFF7000),
          ),
          SizedBox(height: 16.h),
          AppButton(
            text: S.of(context).cancel,
            onPressed: () => GoRouter.of(context).pop(),
            color: Colors.white,
            borderColor: const Color(0xFFDCDCDC),
            textColor: Colors.black,
          ),
          SizedBox(height: 36.h),
          Text.rich(
            TextSpan(
              text: '${S().confirmAgreement} ',
              style: font12w400.copyWith(color: const Color(0xFF8A8A8A)),
              children: [
                _linkText(S().termsAndConditions),
                _linkText(', ${S().keyRisks}'),
                _linkText(', ${S().paymentTerms}'),
                const TextSpan(text: ' and '),
                _linkText(S().keyFacts),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  TextSpan _linkText(String text) {
    return TextSpan(
      text: text,
      style: font12w400.copyWith(
        color: Colors.black,
        decoration: TextDecoration.underline,
      ),
    );
  }
}
