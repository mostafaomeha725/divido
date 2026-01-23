import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_calculator_cubit.dart';
import 'package:divido/features/single_property/presentation/widgets/amount_and_most_popular.dart';
import 'package:divido/features/single_property/presentation/widgets/details_investment_calcaulator.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentCalculator extends StatefulWidget {
  const InvestmentCalculator({super.key});

  @override
  State<InvestmentCalculator> createState() =>
      _InvestmentCalculatorState();
}

class _InvestmentCalculatorState extends State<InvestmentCalculator> {
  String projectedValue = '';

  String annualIncome = '';

  String roiPercent = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      InvestmentCalculatorCubit,
      InvestmentCalculatorState
    >(
      builder: (context, state) {
        final data = state is InvestmentCalculatorSuccess
            ? state.data
            : null;
        projectedValue =
            data?.projectedValue.toString() ?? projectedValue;
        annualIncome = data?.annualIncome.toString() ?? annualIncome;
        roiPercent = data?.roiPercent.toString() ?? roiPercent;

        return Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppText(
                S().projectedValue,
                alignment: AlignmentDirectional.center,
                style: font12w400.copyWith(
                  color: const Color(0xff8A8A8A),
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText("EGP ", style: font26w400),
                  AppText(
                    projectedValue.toString(),
                    style: font26w700,
                  ),
                  SizedBox(width: 9.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x1AFF7000),
                      border: Border.all(
                        color: const Color(0xFFFF7000),
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: AppText(
                      "$roiPercent%",
                      style: font14w500.copyWith(
                        color: const Color(0xffFF7000),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              DetailsInvestmentCalculator(
                projectedValue: projectedValue.toString(),
                annualIncome: annualIncome.toString(),
              ),

              SizedBox(height: 24.h),
              const AmountAndMostPopular(),
            ],
          ),
        );
      },
    );
  }
}
