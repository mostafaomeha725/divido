import 'package:divido/features/profile/presentation/screen/widgets/update_info_request_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UpdateInfoRequestSheetScreen {
  static Future<void> updateInfoRequestSheetScreen({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: UpdateInfoRequestSheetScreenBody(),
      onPressed: () {
        GoRouter.of(context).pop();
      },
    );
  }
}
