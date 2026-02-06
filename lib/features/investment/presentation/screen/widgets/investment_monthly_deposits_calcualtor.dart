import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/investment/presentation/cubit/calculator_with_net_cubit.dart';
import 'package:divido/features/investment/presentation/screen/widgets/mini_card.dart';
import 'package:divido/features/investment/presentation/screen/widgets/portfolio_chart.dart';
import 'package:divido/features/investment/presentation/screen/widgets/projection_legend.dart';
import 'package:divido/features/investment/presentation/screen/widgets/styled_dropdown.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentMonthlyDepositsCalcualtor extends StatefulWidget {
  const InvestmentMonthlyDepositsCalcualtor({
    super.key,
    this.propertyId = 1,
  });

  final int propertyId;

  @override
  State<InvestmentMonthlyDepositsCalcualtor> createState() =>
      _InvestmentMonthlyDepositsCalcualtorState();
}

class _InvestmentMonthlyDepositsCalcualtorState
    extends State<InvestmentMonthlyDepositsCalcualtor> {
  int _amount = 25000;
  int _years = 5;
  num _netYieldPercent = 6;
  static const int _step = 25000;

  static const List<int> _yearsOptions = [5, 10, 15];
  static const List<num> _netYieldOptions = [6, 8, 10];

  void _fetchCalculator() {
    context.read<CalculatorWithNetCubit>().calculate(
      propertyId: widget.propertyId,
      amount: _amount,
      years: _years,
      netYieldPercentAnnual: _netYieldPercent,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _fetchCalculator(),
    );
  }

  String _formatNumber(int value) {
    final s = value.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xC2EBEBEB),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(S().monthlyDeposits, style: font14w400),
          SizedBox(height: 24.h),
          _buildAmountRow(),
          SizedBox(height: 16.h),
          BlocBuilder<CalculatorWithNetCubit, CalculatorWithNetState>(
            buildWhen: (prev, curr) => prev != curr,
            builder: (context, state) {
              if (state is CalculatorWithNetSuccess) {
                final d = state.data;
                return Row(
                  children: [
                    MiniCard(
                      title: 'EGP ${_formatNumber(d.projectedValue)}',
                      subtitle: S().portfolioAfter5Years,
                      icon: Assets.money,
                      isearn: true,
                    ),
                    SizedBox(width: 12.w),
                    MiniCard(
                      title: 'EGP ${_formatNumber(d.monthlyIncome)}',
                      subtitle: S().monthlyIncomeAfter5Years,
                      icon: Assets.graph,
                      isearn: true,
                    ),
                  ],
                );
              }
              if (state is CalculatorWithNetLoading) {
                return SizedBox(
                  height: 80.h,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              return Row(
                children: [
                  MiniCard(
                    title: 'EGP --',
                    subtitle: S().portfolioAfter5Years,
                    icon: Assets.money,
                    isearn: true,
                  ),
                  SizedBox(width: 12.w),
                  MiniCard(
                    title: 'EGP --',
                    subtitle: S().monthlyIncomeAfter5Years,
                    icon: Assets.graph,
                    isearn: true,
                  ),
                ],
              );
            },
          ),
          SizedBox(height: 24.h),
          const PortfolioChart(),
          Row(children: []),
          SizedBox(height: 20.h),
          ProjectionLegend(),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: StyledDropdown(
                  key: ValueKey('years_$_years'),
                  items: _yearsOptions
                      .map((y) => '$y years')
                      .toList(),
                  initialValue: '$_years years',
                  onChanged: (val) {
                    final year = int.tryParse(
                      (val ?? '').replaceAll(' years', ''),
                    );
                    if (year != null &&
                        _yearsOptions.contains(year)) {
                      setState(() => _years = year);
                      _fetchCalculator();
                    }
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: StyledDropdown(
                  key: ValueKey('yield_$_netYieldPercent'),
                  items: _netYieldOptions
                      .map((n) => '$n% Net Yield')
                      .toList(),
                  initialValue: '$_netYieldPercent% Net Yield',
                  onChanged: (val) {
                    final percent = num.tryParse(
                      (val ?? '')
                          .replaceAll('% Net Yield', '')
                          .trim(),
                    );
                    if (percent != null &&
                        _netYieldOptions.contains(percent)) {
                      setState(() => _netYieldPercent = percent);
                      _fetchCalculator();
                    }
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          AppText(
            S().chartNote,
            style: font12w400,
            overflow: TextOverflow.visible,
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey, thickness: 0.4),
          SizedBox(height: 12.h),
          AppText(
            S().calculatorNote,
            style: font12w400,
            overflow: TextOverflow.visible,
          ),
        ],
      ),
    );
  }

  Widget _buildAmountRow() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xfff7f7f7),
        border: Border.all(color: const Color(0xffDCDCDC)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  if (_amount > _step) {
                    setState(() => _amount -= _step);
                    _fetchCalculator();
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.remove,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                ),
              ),
              SizedBox(width: 22.w),
              Padding(
                padding: EdgeInsets.only(top: 6.h),
                child: AppText(
                  'EGP',
                  style: font18w500.copyWith(
                    color: const Color(0xff8A8A8A),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: AppText(_amount.toString(), style: font26w700),
          ),
          GestureDetector(
            onTap: () {
              setState(() => _amount += _step);
              _fetchCalculator();
            },
            child: Container(
              padding: EdgeInsets.all(6.w),
              decoration: const BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add,
                color: Colors.white,
                size: 24.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
