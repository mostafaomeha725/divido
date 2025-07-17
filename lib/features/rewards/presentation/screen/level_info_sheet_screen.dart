import 'package:divido/features/rewards/presentation/screen/widgets/level_info_sheet_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LevelInfoSheetScreen {
  static Future<void> levelInfoSheetScreen({
    required BuildContext context,
    required String assetName,
    required String levelName,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: LevelInfoSheetScreenBody(
        assetName: assetName,
        levelName: levelName,
      ),
      onPressed: () {
        GoRouter.of(context).pop();
      },
    );
  }
}
