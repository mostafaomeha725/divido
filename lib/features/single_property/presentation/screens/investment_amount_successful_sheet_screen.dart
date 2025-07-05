import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_amount_successful_sheet_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InvestmentAmountSuccessfulSheetScreen {
  static Future<void> investmentAmountSuccessfulSheetScreen({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: InvestmentAmountSuccessfulSheetScreenBody(),
      onPressed: () {
        GoRouter.of(context).pop();
      },
      // height: MediaQuery.of(context).size.height * 0.7,
    );
  }
}
