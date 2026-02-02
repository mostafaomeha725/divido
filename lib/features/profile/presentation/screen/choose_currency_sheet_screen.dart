import 'package:divido/core/routes/app_routes.dart';
import 'package:divido/features/profile/presentation/widgets/choose_currency_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:divido/features/wallet/data/model/wallet_response.dart';
import 'package:flutter/material.dart';

class ChooseCurrencySheetScreen {
  static Future<void> chooseCurrencySheetScreen({
    required BuildContext context,
    required List<Currency> currencies,
    required Function(Currency currency) onChooseCurrency,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: ChooseCurrencySheetScreenBody(
        currencies: currencies,
        onChooseCurrency: onChooseCurrency,
      ),
      onPressed: () {
        Navigator.pop(navigatorKey!.currentState!.context);
      },
    );
  }
}
