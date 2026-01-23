import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_calculator_cubit.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_cubit.dart';
import 'package:divido/features/single_property/presentation/widgets/price_card_most_popular.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AmountAndMostPopular extends StatefulWidget {
  const AmountAndMostPopular({super.key, this.isinvestment = true});
  final bool isinvestment;
  @override
  State<AmountAndMostPopular> createState() =>
      _AmountAndMostPopularState();
}

class _AmountAndMostPopularState extends State<AmountAndMostPopular> {
  int selectedAmount = 25000;
  final int step = 25000;
  final List<int> presetAmounts = [25000, 50000, 100000, 150000];

  @override
  void initState() {
    super.initState();
    context.read<InvestmentCubit>().setAmount(selectedAmount);
  }

  void increaseAmount() {
    setState(() {
      selectedAmount += step;
    });
    context.read<InvestmentCubit>().setAmount(selectedAmount);
    context.read<InvestmentCalculatorCubit>().calculateInvestment(
      amount: selectedAmount.toDouble(),
    );
  }

  void decreaseAmount() {
    setState(() {
      if (selectedAmount > step) {
        selectedAmount -= step;
      }
    });
    context.read<InvestmentCubit>().setAmount(selectedAmount);
    context.read<InvestmentCalculatorCubit>().calculateInvestment(
      amount: selectedAmount.toDouble(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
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
                    onTap: decreaseAmount,
                    child: _buildCounterButton(Icons.remove),
                  ),
                  SizedBox(width: 22.w),
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: AppText(
                      "EGP",
                      style: font18w500.copyWith(
                        color: const Color(0xff8A8A8A),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: AppText(
                  selectedAmount.toString(),
                  style: font26w700,
                ),
              ),
              GestureDetector(
                onTap: increaseAmount,
                child: _buildCounterButton(Icons.add),
              ),
            ],
          ),
        ),
        widget.isinvestment
            ? Column(
                children: [
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppSVG(assetName: Assets.electric),
                      SizedBox(width: 12.w),
                      AppText(
                        S().mostPopular,
                        style: font16w700.copyWith(
                          color: const Color(0xffFF7000),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  PriceCardMostPopular(
                    amounts: presetAmounts,
                    selectedAmount: selectedAmount,
                    onSelect: (int? value) {
                      setState(() {
                        selectedAmount = value ?? 0;
                      });
                      context.read<InvestmentCubit>().setAmount(
                        selectedAmount,
                      );
                      context
                          .read<InvestmentCalculatorCubit>()
                          .calculateInvestment(
                            amount: selectedAmount.toDouble(),
                          );
                    },
                  ),
                ],
              )
            : SizedBox(),
      ],
    );
  }

  Widget _buildCounterButton(IconData icon) {
    return Container(
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 24.sp),
    );
  }
}
