import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/extensions/ext.dart';
import 'package:divido/core/extensions/extensions.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/bouncing_widgets.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/data/model/property_data_model.dart';
import 'package:divido/features/home/presentation/screens/widgets/information_property_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/line_price_property_card.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:divido/features/single_property/presentation/screens/investment_amount_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/screens/investment_starategy_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/widgets/Why_investment_in_egypt.dart';
import 'package:divido/features/single_property/presentation/widgets/developer_card.dart';
import 'package:divido/features/single_property/presentation/widgets/document_item.dart';
import 'package:divido/features/single_property/presentation/widgets/exit_option_card.dart';
import 'package:divido/features/single_property/presentation/widgets/financial_breakdown_widget.dart';
import 'package:divido/features/single_property/presentation/widgets/funding_timeline_section.dart';
import 'package:divido/features/single_property/presentation/widgets/guaranteed_card.dart';
import 'package:divido/features/single_property/presentation/widgets/have_any_question.dart';
import 'package:divido/features/single_property/presentation/widgets/how_it_work_card.dart';
import 'package:divido/features/single_property/presentation/widgets/investment_avarage.dart';
import 'package:divido/features/single_property/presentation/widgets/investment_calculator.dart';
import 'package:divido/features/single_property/presentation/widgets/investment_starategy.dart';
import 'package:divido/features/single_property/presentation/widgets/investment_starategy_card.dart';
import 'package:divido/features/single_property/presentation/widgets/leasing_strategy_card.dart';
import 'package:divido/features/single_property/presentation/widgets/location_and_price_property.dart';
import 'package:divido/features/single_property/presentation/widgets/map_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class AllWidgetPropertyScreenBody extends StatelessWidget {
  const AllWidgetPropertyScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SinglePropertyCubit, SinglePropertyState>(
      buildWhen: (previous, current) =>
          current is SinglePropertySuccess,
      listener: (context, state) {},
      builder: (context, state) {
        return state is SinglePropertySuccess
            ? Transform.translate(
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
                      LocationAndPriceProperty(
                        property: state.property,
                      ),
                      SizedBox(height: 8.h),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: LinePricePropertyCard(
                          funded:
                              '${state.property.percentageFunded}% Funded',
                          percentageFunded:
                              state.property.percentageFunded,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    AppSVG(
                                      assetName: Assets.electric,
                                    ),
                                    AppText(
                                      ' ${state.property.percentageFunded}% Funded',
                                      style: font14w400.copyWith(
                                        color: Color(0xffFF7000),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    AppText(
                                      'EGP ${state.property.availableToInvest.toString()} available',
                                      style: font14w400.copyWith(
                                        color: Color(0xff8A8A8A),
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Tooltip(
                                      message: S().amountStillOpen,

                                      triggerMode:
                                          TooltipTriggerMode.tap,

                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF333333,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(
                                              8.r,
                                            ),
                                      ),
                                      textStyle: font12w400,
                                      padding: EdgeInsets.all(12.w),
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 20.w,
                                      ),

                                      child: Icon(
                                        Icons.info,
                                        size: 18.sp,
                                        color: const Color(
                                          0xffd1d1d0,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            // SizedBox(height: 18.h),
                            // RecentInvestorsBanner(
                            //   investorCount: state.property.investorCount,
                            // ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18.h),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: InformationPropertyCard(
                          data: PropertyDataModel(
                            image: Assets.passpord,
                            title: state.property.title,
                            bedrooms:
                                state.property.beds?.toInt() ?? 0,
                            location:
                                '${state.property.region.title}, ${state.property.country.title}',
                            price: state.property.totalPrice
                                .toString(),
                            investmentTerm:
                                state.property.investmentTerm ?? '',
                            totalReturn: state
                                .property
                                .yearlyInvestmentReturn
                                .toString(),
                            netYield: state.property.netYield
                                .toString(),
                            annualizedReturn: state
                                .property
                                .annualCapitalGrowth
                                .toString(),
                            investors:
                                '${state.property.investorCount} investors',
                            daysLeft:
                                '${state.property.daysLeft} days left',
                            funded:
                                '${state.property.percentageFunded}% Funded',
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      HowItWorkCard(),
                      SizedBox(height: 12.h),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Row(
                          children: [
                            AppSVG(assetName: Assets.chess),
                            SizedBox(width: 10.w),
                            Padding(
                              padding: EdgeInsets.only(top: 8.h),
                              child: AppText(
                                S().investmentStrategy,
                                style: font18w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18.h),
                      for (var strategy in state.property.strategies)
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 5.h,
                          ),
                          child: InvestmentStrategyCard(
                            lists: strategy.lists,
                            title: strategy.title,
                            subtitle: strategy.description,
                            assetName: strategy.icon,
                            colorImage: strategy.color.toColor(),
                            colorContainer: Color(0xFFfff8f2),
                          ),
                        ),
                      // InvestmentStrategyCard(
                      //   title: S().capitalGrowth,
                      //   subtitle: S().capitalGrowthDesc,
                      //   assetName: Assets.plant,
                      //   colorImage: Color(0xffffeada),
                      //   colorContainer: Color(0xFFfff8f2),
                      // ),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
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
                                  propertyId: state.property.id,
                                );
                              },
                              icon: Icon(
                                Icons.info_outline_rounded,
                                size: 20.sp,
                              ),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Row(
                          children: [
                            AppSVG(assetName: Assets.keyRound),
                            SizedBox(width: 10.w),
                            AppText(
                              S().leasingStrategy,
                              style: font18w500,
                            ),
                          ],
                        ),
                      ),
                      LeasingStrategyCard(),
                      GuaranteedCard(),
                      FinancialBreakdownWidget(),
                      SizedBox(height: 16.h),
                      FundingTimelineSection(),
                      ExitOptionsCard(),
                      DeveloperCard(
                        imageUrl: state.property.developer.icon ?? '',
                        title: state.property.developer.name ?? '',
                        description:
                            state.property.developer.description ??
                            '',
                      ),
                      MapCard(),
                      SizedBox(height: 12.h),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Row(
                          children: [
                            AppSVG(
                              assetName: Assets.documents,
                              width: 24.w,
                              height: 24.h,
                            ),
                            SizedBox(width: 10.w),
                            AppText(
                              'Documents (${state.property.documents.length})',
                              style: font18w500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 14.h),
                      Padding(
                        padding: EdgeInsets.only(
                          right: 16.w,
                          left: 24.w,
                        ),
                        child: Column(
                          children: [
                            for (var document
                                in state.property.documents)
                              BounceIt(
                                onPressed: () {
                                  launchUrl(
                                    Uri.parse(document.documentUrl),
                                  );
                                },
                                child: DocumentItem(
                                  title: document.documentName,
                                  subtitle: document.type,
                                  iconPath: document.icon == 'pdf'
                                      ? Assets.pdf
                                      : document.icon == 'xls'
                                      ? Assets.xls
                                      : Assets.pdf,
                                ),
                              ),
                            // DocumentItem(
                            //   title: 'Document Title',
                            //   subtitle: 'xls',
                            //   iconPath: Assets.xls,
                            // ),
                            // DocumentItem(
                            //   title: 'Document Title',
                            //   subtitle: 'Pdf',
                            //   iconPath: Assets.pdf,
                            // ),
                            // DocumentItem(
                            //   title: 'Document Title',
                            //   subtitle: 'Pdf',
                            //   iconPath: Assets.pdf,
                            // ),
                            SizedBox(height: 32.h),
                            HaveAnyQuestion(),
                            SizedBox(height: 16.h),
                            ButtonLeftIcon.icon(
                              width: double.infinity,
                              text: S().contactUs,
                              textColor: Colors.black,
                              onPressed: () {},
                              borderColor: Colors.grey,
                              child: AppSVG(
                                assetName: Assets.message,
                              ),
                            ),
                            SizedBox(height: 34.h),
                            Row(
                              children: [
                                AppSVG(
                                  assetName: Assets.home,
                                  width: 24.w,
                                  height: 24.h,
                                ),
                                SizedBox(width: 10.w),
                                AppText(
                                  S().similarProperties,
                                  style: font18w500,
                                  textPadding: EdgeInsets.only(
                                    top: 6.h,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink();
      },
    );
  }
}
