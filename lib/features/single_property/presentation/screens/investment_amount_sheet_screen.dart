import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:divido/features/single_property/presentation/cubit/investment_cubit.dart';
import 'package:divido/features/single_property/presentation/widgets/investment_amount_sheet_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/single_property_cubit.dart';

class InvestmentAmountSheetScreen {
  static Future<void> investmentAmountSheetScreen({
    required BuildContext context,
    required String propertyId,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: BlocProvider.value(
        value: context.read<InvestmentCubit>(),
        child: InvestmentAmountSheetScreenBody(
          propertyId: propertyId,
        ),
      ),
      onPressed: () {
        GoRouter.of(context).pop();
      },
    ).whenComplete(() {
      if (context.mounted) {
        context.read<SinglePropertyCubit>().getSingleProperty(
          propertyId,
        );
      }
    });
  }
}
