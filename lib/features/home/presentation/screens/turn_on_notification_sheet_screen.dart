import 'package:divido/core/routes/route_paths.dart';

import 'package:divido/features/home/presentation/screens/widgets/show_turn_on_notification_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowTurnOnNotificationSheetScreen {
  static Future<void> showTurnOnNotificationSheet({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      barrierColor: Colors.black,
      widgets: ShowTurnOnNotificationSheetScreenBody(),
      onPressed: () {
        GoRouter.of(context).pushReplacement(Routes.mainNavigationScreen);
      },
      height: 475.h,
    );
  }
}
