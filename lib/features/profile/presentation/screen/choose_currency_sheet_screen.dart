import 'package:divido/features/profile/presentation/screen/widgets/choose_currency_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChooseCurrencySheetScreen {
  static Future<void> chooseCurrencySheetScreen({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: ChooseCurrencySheetScreenBody(),
      onPressed: () {
        GoRouter.of(context).pop();
      },
    );
  }
}
