import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/investment_amount_successful_sheet_screen.dart';
import 'package:divido/features/single_property/presentation/widgets/amount_and_most_popular.dart';
import 'package:divido/features/single_property/presentation/widgets/details_investment_calcaulator.dart';
import 'package:divido/features/single_property/presentation/widgets/payment_method_section_default.dart';
import 'package:divido/features/wallet/presentation/screens/webview_pay_screen.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/investment_cubit.dart';

class InvestmentAmountSheetScreenBody extends StatefulWidget {
  const InvestmentAmountSheetScreenBody({
    super.key,
    required this.propertyId,
  });

  final String propertyId;

  @override
  State<InvestmentAmountSheetScreenBody> createState() =>
      _InvestmentAmountSheetScreenBodyState();
}

class _InvestmentAmountSheetScreenBodyState
    extends State<InvestmentAmountSheetScreenBody> {
  late final InvestmentCubit investmentCubit;

  @override
  void initState() {
    super.initState();
    context.read<InvestmentCubit>().selectPaymentMethod(S().wallet);
    investmentCubit = context.read<InvestmentCubit>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<InvestmentCubit, InvestmentState>(
      listener: (context, state) {
        if (state is InvestWalletSuccess) {
          Navigator.pop(context);
          InvestmentAmountSuccessfulSheetScreen.investmentAmountSuccessfulSheetScreen(
            context: context,
          );
        }
        if (state is InvestCardSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return WebviewPayScreen(
                  redirectUrl: state.data.redirectUrl ?? '',
                );
              },
            ),
          ).then((value) {
            if (context.mounted) {
              Navigator.pop(context);
            }
          });
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 16.w,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                S().amount,
                style: font16w400,
                alignment: AlignmentDirectional.center,
              ),
              SizedBox(height: 28.h),
              const AmountAndMostPopular(),
              SizedBox(height: 22.h),
              const DetailsInvestmentCalculator(
                isSheet: true,
                projectedValue: '-1',

                annualIncome: '-1',
              ),
              SizedBox(height: 36.h),
              PaymentMethodSectionDefault(
                onSelected: (method) {
                  investmentCubit.selectPaymentMethod(method);
                },
              ),
              AppButton(
                text: S().investNow,
                onPressed: () {
                  investmentCubit.invest(
                    propertyId: int.parse(widget.propertyId),
                  );
                },
                color: const Color(0XFFFF7000),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
