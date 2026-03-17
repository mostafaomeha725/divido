import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/data/model/portfolio_response.dart'
    hide PortfolioChart;
import 'package:divido/features/investment/presentation/cubit/available_properties_cubit.dart';
import 'package:divido/features/investment/presentation/cubit/portfolio_cubit.dart';
import 'package:divido/features/investment/presentation/screen/widgets/chart_widget.dart';
import 'package:divido/features/investment/presentation/screen/widgets/get_started_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/income_summary_widget.dart';
import 'package:divido/features/investment/presentation/screen/widgets/investment_monthly_deposits_calcualtor.dart';
import 'package:divido/features/investment/presentation/screen/widgets/portfolio_value_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/property_list_screen.dart';
import 'package:divido/features/investment/presentation/screen/widgets/time_range_selector_widget.dart';
import 'package:divido/features/investment/presentation/screen/widgets/top_numbers_row.dart';
import 'package:divido/generated/l10n.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class InvestmentTabSection extends StatefulWidget {
  const InvestmentTabSection({super.key});

  @override
  State<InvestmentTabSection> createState() =>
      _InvestmentTabSectionState();
}

class _InvestmentTabSectionState extends State<InvestmentTabSection> {
  int selectedNumber = 16;

  static List<FlSpot> _chartPointsToSpots(
    List<PortfolioChartPoint>? points,
  ) {
    if (points == null || points.isEmpty) return [];
    return points
        .asMap()
        .entries
        .map(
          (e) => FlSpot(e.key.toDouble(), e.value.value.toDouble()),
        )
        .toList();
  }

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PortfolioCubit>()..loadPortfolio(range: '1M'),
      child: SingleChildScrollView(
        controller: _scrollController,
        child: BlocBuilder<PortfolioCubit, PortfolioState>(
          builder: (context, portfolioState) {
            final portfolioData = portfolioState is PortfolioSuccess
                ? portfolioState.data
                : null;
            final selectedRange = portfolioState is PortfolioSuccess
                ? portfolioState.selectedRange
                : '1M';
            final chartSpots = portfolioData?.chart != null
                ? _chartPointsToSpots(portfolioData!.chart!.points)
                : <FlSpot>[];

            return Column(
              children: [
                Container(
                  height: 80.h,
                  color: const Color(0xfffff7ef),
                ),
                PortfolioValueCard(
                  portfolioData: portfolioData,
                  onTap: () {
                    _scrollController.animateTo(
                      _scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 1000),
                      curve: Curves.easeInOut,
                    );
                  },
                ),
                SizedBox(height: 30.h),
                TopNumbersRow(),
                SizedBox(height: 20.h),
                ChartWidget(
                  selectedRange: selectedRange,
                  chartSpots: chartSpots,
                ),
                SizedBox(height: 20.h),
                Divider(color: Colors.grey.shade300),
                SizedBox(height: 20.h),
                TimeRangeSelectorWidget(
                  selectedRange: selectedRange,
                  onRangeSelected: (range) => context
                      .read<PortfolioCubit>()
                      .loadPortfolio(range: range),
                ),
                SizedBox(height: 20.h),
                IncomeSummaryWidget(portfolioData: portfolioData),
                SizedBox(height: 20.h),
                GetStartedCard(),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppText(
                    S().earningsOverTime,
                    style: font18w700,
                  ),
                ),
                InvestmentMonthlyDepositsCalcualtor(),
                SizedBox(height: 16.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(S().myProperties, style: font18w700),
                      GestureDetector(
                        onTap: () =>
                            context.push(Routes.myPropertiesScreen),
                        child: AppText(
                          S().seeAll,
                          style: font16w400.copyWith(
                            color: const Color(0xffFF7000),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6.h),
                SizedBox(
                  height: 460.h,
                  child: BlocProvider(
                    create: (_) =>
                        sl<AvailablePropertiesCubit>()
                          ..loadAvailableProperties(),
                    child: const PropertyListScreen(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
