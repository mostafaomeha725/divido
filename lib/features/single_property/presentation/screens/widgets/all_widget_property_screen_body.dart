import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/data/model/property_data_model.dart';
import 'package:divido/features/home/presentation/screens/widgets/information_property_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/line_price_property_card.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/single_property/presentation/screens/investment_amount_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/screens/investment_starategy_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/Why_investment_in_egypt.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/developer_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/document_item.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/exit_option_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/financial_breakdown_widget.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/funding_timeline_section.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/guaranteed_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/have_any_question.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/how_it_work_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_avarage.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_calculator.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_starategy.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_starategy_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/leasing_strategy_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/location_and_price_property.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/map_card.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/recent_investors_banner.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllWidgetPropertyScreenBody extends StatelessWidget {
  const AllWidgetPropertyScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -26.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(33.r),
            topRight: Radius.circular(33.r),
          ),
        ),
        child: Column(
          children: [
            LocationAndPriceProperty(),
            SizedBox(height: 8.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: LinePricePropertyCard(funded: '50% Funded'),
            ),
            SizedBox(height: 8.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          AppSVG(assetName: Assets.electric),
                          AppText(
                            ' 50% Funded',
                            style: font14w400.copyWith(
                              color: Color(0xffFF7000),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          AppText(
                            'EGP 210,066 available',
                            style: font14w400.copyWith(
                              color: Color(0xff8A8A8A),
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Icon(
                            Icons.info,
                            size: 18.sp,
                            color: Color(0xffd1d1d0),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  RecentInvestorsBanner(),
                ],
              ),
            ),
            SizedBox(height: 18.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: InformationPropertyCard(
                data: PropertyDataModel(
                  image: Assets.passpord,
                  title: 'Blissful Living Studio',
                  bedrooms: 2,
                  location: 'Cairo, Egypt',
                  price: '1,546,000',
                  investmentTerm: '10-16 M',
                  totalReturn: '48.88%',
                  netYield: '5.12%',
                  annualizedReturn: '9.78%',
                  investors: '164 investors',
                  daysLeft: '18 days left',
                  funded: '20% Funded',
                ),
              ),
            ),
            SizedBox(height: 24.h),
            HowItWorkCard(),
            SizedBox(height: 14.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  AppSVG(assetName: Assets.chess),
                  SizedBox(width: 10.w),
                  AppText(S().investmentStrategy, style: font18w500),
                ],
              ),
            ),
            SizedBox(height: 22.h),
            InvestmentStrategyCard(
              title: S().capitalGrowth,
              subtitle: S().capitalGrowthDesc,
              assetName: Assets.plant,
              colorImage: Color(0xffffeada),
              colorContainer: Color(0xFFfff8f2),
            ),
            InvestmentStarategy(
              assetName: Assets.stars,
              title: S().learnInvestmentStrategy,
              onTap: () {
                InvestmentStarategySheetScreen.investmentStarategySheetScreen(
                  context: context,
                );
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  Icon(Icons.calculate_outlined),
                  SizedBox(width: 10.w),
                  AppText(
                    S().investmentCalculator,
                    style: font18w500,
                    textPadding: EdgeInsets.only(top: 4.h),
                  ),
                  IconButton(
                    onPressed: () {
                      InvestmentAmountSheetScreen.investmentAmountSheetScreen(
                        context: context,
                      );
                    },
                    icon: Icon(Icons.info_outline_rounded, size: 20.sp),
                  ),
                ],
              ),
            ),
            InvestmentCalculator(),
            SizedBox(height: 32.h),
            WhyInvestmentInEgypt(),
            InvestmentAverage(
              assetName: Assets.earthSolid,
              title: '+5%',
              subtitle: S().globalAverage,
            ),
            InvestmentAverage(
              assetName: Assets.egypt,
              title: '+55%',
              subtitle: S().egyptAverage,
            ),
            InvestmentStarategy(
              assetName: Assets.earthSolid,
              title: S().viewGlobalBreakdown,
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  AppSVG(assetName: Assets.keyRound),
                  SizedBox(width: 10.w),
                  AppText(S().leasingStrategy, style: font18w500),
                ],
              ),
            ),
            LeasingStrategyCard(),
            GuaranteedCard(),
            FinancialBreakdownWidget(),
            SizedBox(height: 16.h),
            FundingTimelineSection(),
            ExitOptionsCard(),
            DeveloperCard(),
            MapCard(),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  AppSVG(
                    assetName: Assets.documents,
                    width: 24.w,
                    height: 24.h,
                  ),
                  SizedBox(width: 10.w),
                  AppText('Documents (4)', style: font18w500),
                ],
              ),
            ),
            SizedBox(height: 14.h),
            Padding(
              padding: EdgeInsets.only(right: 16.w, left: 24.w),
              child: Column(
                children: [
                  DocumentItem(
                    title: 'Document Title',
                    subtitle: 'Pdf',
                    iconPath: Assets.pdf,
                  ),
                  DocumentItem(
                    title: 'Document Title',
                    subtitle: 'xls',
                    iconPath: Assets.xls,
                  ),
                  DocumentItem(
                    title: 'Document Title',
                    subtitle: 'Pdf',
                    iconPath: Assets.pdf,
                  ),
                  DocumentItem(
                    title: 'Document Title',
                    subtitle: 'Pdf',
                    iconPath: Assets.pdf,
                  ),
                  SizedBox(height: 32.h),
                  HaveAnyQuestion(),
                  SizedBox(height: 16.h),
                  ButtonLeftIcon.icon(
                    width: double.infinity,
                    text: S().contactUs,
                    textColor: Colors.black,
                    onPressed: () {},
                    borderColor: Colors.grey,
                    child: AppSVG(assetName: Assets.message),
                  ),
                  SizedBox(height: 34.h),
                  Row(
                    children: [
                      AppSVG(assetName: Assets.home, width: 24.w, height: 24.h),
                      SizedBox(width: 10.w),
                      AppText(
                        S().similarProperties,
                        style: font18w500,
                        textPadding: EdgeInsets.only(top: 6.h),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
