import 'package:divido/features/profile/presentation/screen/widgets/remove_account_request_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RemoveAccountRequestSheetScreen {
  static Future<void> removeAccountRequestSheetScreen({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: RemoveAccountRequestSheetScreenBody(),
      onPressed: () {
        GoRouter.of(context).pop();
      },
    );
  }
}
