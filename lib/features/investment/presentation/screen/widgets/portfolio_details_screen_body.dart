import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/presentation/screen/widgets/Investment_amount_card_portfolio.dart';
import 'package:divido/features/investment/presentation/screen/widgets/amount_portfolio_text_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/rental_payoutscard_portfolio.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/document_item.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PortfolioDetailsScreenBody extends StatelessWidget {
  const PortfolioDetailsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            children: [
              AppAsset(
                assetName: Assets.propertyimage2,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 400.h,
              ),
              Positioned(
                top: 50.h,
                left: 16.w,
                right: 16.w,
                child: Row(
                  children: [
                    AppbarIconProperty(
                      icon: Icons.arrow_back_ios_new,
                      color: Colors.white,
                      onTap: () => GoRouter.of(context).pop(),
                    ),
                    SizedBox(width: 12.w),
                    AppText(
                      "Blissful Living Studio",
                      style: font20w500.copyWith(
                        color: Colors.white,
                        fontSize: 20.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Transform.translate(
            offset: Offset(0, -26.h),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      height: 6.h,
                      width: 45.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(36.r),
                        color: const Color(0xffDDDFDF),
                      ),
                    ),
                  ),
                  SizedBox(height: 42.h),
                  Column(
                    children: [
                      AppText(
                        S().propertyPrice,
                        alignment: AlignmentDirectional.center,
                        style: font14w700.copyWith(
                          color: const Color(0xffB4B2AD),
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText(
                            "1,546,000",
                            style: font28w500.copyWith(
                              color: const Color(0xffFF7000),
                              fontSize: 28.sp,
                            ),
                          ),
                          AppText(
                            " EGP",
                            style: font24w700.copyWith(
                              color: Colors.black,
                              fontSize: 24.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  const AmountportfolioTextCard(),
                  SizedBox(height: 24.h),
                  ButtonLeftIcon.icon(
                    width: double.infinity,
                    onPressed: () {},
                    text: S().viewPropertyDetails,
                    textColor: const Color(0xffE37608),
                    borderColor: const Color(0xffFF7000),
                    textSize: 16.sp,
                    color: const Color(0xfffff1e5),
                    textWeight: FontWeight.w700,
                    height: 48.h,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: const AppSVG(assetName: Assets.addtolist),
                    ),
                  ),
                  SizedBox(height: 48.h),
                  AppText(
                    S().myInvestments,
                    style: font18w700.copyWith(fontSize: 18.sp),
                  ),
                  SizedBox(height: 10.h),
                  const Investmentamountcardportfolio(),
                  SizedBox(height: 24.h),
                  AppText(
                    S().rentalPayouts,
                    style: font18w700.copyWith(fontSize: 18.sp),
                  ),
                  SizedBox(height: 10.h),
                  const RentalPayoutscardportfolio(),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      AppSVG(
                        assetName: Assets.documents,
                        width: 24.w,
                        height: 24.h,
                      ),
                      SizedBox(width: 10.w),
                      AppText(
                        S().documents,
                        style: font18w500.copyWith(fontSize: 18.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 14.h),
                  const DocumentItem(
                    title: 'Document Title',
                    subtitle: 'Pdf',
                    iconPath: Assets.pdf,
                  ),
                  const DocumentItem(
                    title: 'Document Title',
                    subtitle: 'xls',
                    iconPath: Assets.xls,
                  ),
                  const DocumentItem(
                    title: 'Document Title',
                    subtitle: 'Pdf',
                    iconPath: Assets.pdf,
                  ),
                  const DocumentItem(
                    title: 'Document Title',
                    subtitle: 'Pdf',
                    iconPath: Assets.pdf,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
