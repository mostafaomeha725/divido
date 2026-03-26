import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_calculator_cubit.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:divido/features/single_property/presentation/screens/investment_amount_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/widgets/all_widget_property_screen_body.dart';
import 'package:divido/features/single_property/presentation/widgets/image_property_screen_body_widget.dart';
import 'package:divido/features/single_property/presentation/widgets/similar_properties_section.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertyScreenBody extends StatefulWidget {
  const PropertyScreenBody({super.key, required this.propertyId});

  final String propertyId;

  @override
  State<PropertyScreenBody> createState() =>
      _PropertyScreenBodyState();
}

class _PropertyScreenBodyState extends State<PropertyScreenBody> {
  late final SinglePropertyCubit singlePropertyCubit;

  @override
  void initState() {
    super.initState();
    singlePropertyCubit = context.read<SinglePropertyCubit>();
    singlePropertyCubit.getSingleProperty(widget.propertyId);
    singlePropertyCubit.getFundingTimeline(widget.propertyId);
    singlePropertyCubit.getSimilarProperties(widget.propertyId);
    context.read<InvestmentCalculatorCubit>().initCalculateInvestment(
      propertyId: int.parse(widget.propertyId),
      amount: 25000,
      years: 5,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ImagePropertyScreenBodyWidget(
                  propertyId: widget.propertyId,
                ),
                const AllWidgetPropertyScreenBody(),
                const SimilarPropertiesSection(),
              ],
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(bottom: 10.h),
          color: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
          child: Row(
            children: [
              // Expanded(
              //   flex: 10,
              //   child: ButtonLeftIcon.icon(
              //     color: Colors.grey.shade200,
              //     text: S().virtualTour,
              //     textColor: Colors.black,
              //     onPressed: () {
              //       GoRouter.of(
              //         context,
              //       ).push(Routes.virtualTourScreen);
              //     },
              //     child: AppSVG(assetName: Assets.threeD),
              //   ),
              // ),
              // SizedBox(width: 12.w),
              Expanded(
                flex: 10,
                child: AppButton(
                  text: S().startInvesting,
                  color: const Color(0xffFF7000),
                  onPressed: () {
                    InvestmentAmountSheetScreen.investmentAmountSheetScreen(
                      context: context,
                      propertyId: widget.propertyId,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
