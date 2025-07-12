import 'package:divido/features/investment/presentation/screen/widgets/terms_condition_portfolio_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TermsConditionPortfolioSheetScreen {
  static Future<void> termsConditionPortfolioSheet({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: TermsConditionPortfolioSheetScreenBody(),
      onPressed: () {
        GoRouter.of(context).pop();
      },
    );
  }
}
