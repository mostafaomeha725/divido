import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/exchange_info_item.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class GetStartedPortfolioScreenBody extends StatefulWidget {
  const GetStartedPortfolioScreenBody({super.key});

  @override
  State<GetStartedPortfolioScreenBody> createState() =>
      _GetStartedPortfolioScreenBodyState();
}

class _GetStartedPortfolioScreenBodyState
    extends State<GetStartedPortfolioScreenBody> {
  final List<String> imageUrls = [
    Assets.propertyimage2,
    Assets.propertyimage2,
    Assets.propertyimage2,
    Assets.propertyimage2,
    Assets.propertyimage2,
    Assets.propertyimage2,
  ];

  @override
  Widget build(BuildContext context) {
    final halfScreenHeight = MediaQuery.of(context).size.height / 3;

    return Column(
      children: [
        SizedBox(
          height: halfScreenHeight,
          width: double.infinity,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40.r),
                topRight: Radius.circular(40.r),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 80.h,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Wrap(
                      spacing: 12.w,
                      runSpacing: 12.h,
                      alignment: WrapAlignment.center,
                      children: List.generate(imageUrls.length, (index) {
                        final isMain = index == 2;

                        return Container(
                          width: isMain ? 103.w : 70.w,
                          height: isMain ? 103.w : 70.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3.w),
                            image: DecorationImage(
                              image: AssetImage(imageUrls[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: AppText(
            S().startInvestingtohelp,
            style: font24w700,
            alignment: AlignmentDirectional.center,
          ),
        ),
        SizedBox(height: 30.h),
        ExchangeInfoItem(
          istrue: false,
          assetName: Assets.home,
          title: S().displayCurrencyNote,
          description: S().convertedValuesNote,
        ),
        SizedBox(height: 32.h),
        ExchangeInfoItem(
          istrue: false,
          assetName: Assets.annualizedReturn,
          title: S().displayCurrencyNote,
          description: S().convertedValuesNote,
        ),
        SizedBox(height: 32.h),
        ExchangeInfoItem(
          istrue: false,
          assetName: Assets.home,
          title: S().displayCurrencyNote,
          description: S().convertedValuesNote,
        ),
        const Spacer(),
        AppButton(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          text: S().confirm,
          onPressed: () {
            GoRouter.of(context).push(Routes.viewInvestmentAmountScreen);
          },
          color: const Color(0xffFF7000),
        ),
        SizedBox(height: 32.h),
      ],
    );
  }
}
