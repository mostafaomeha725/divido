import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/amount_and_most_popular.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ViewInvestmentAmountScreenBody extends StatelessWidget {
  const ViewInvestmentAmountScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 34.h),
      child: Column(
        children: [
          AppText(S().investmentPrompt, style: font18w500),
          SizedBox(height: 34.h),
          const AmountAndMostPopular(),
          const Spacer(),
          AppButton(
            text: S().confirm,
            onPressed: () {
              GoRouter.of(
                context,
              ).push(Routes.viewPortfolioAmountDetailsScreen);
            },
            color: const Color(0xffFF7000),
          ),
        ],
      ),
    );
  }
}
