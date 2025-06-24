import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '/core/constants/strings.dart';
import '/core/extensions/ext.dart';
import '/core/routes/app_routes.dart';
import '/core/theme/light_colors.dart';
import '/core/theme/styles.dart';
import '/core/utils/safe_print.dart';
import '/core/widgets/custom_button.dart';

void showUpdateAvailableDialog({
  required String message,
  required bool isForceUpdate,
}) {
  final context = navigatorKey!.currentState!.context;

  showDialog(
    context: context,
    // barrierColor: Colors.transparent,
    useSafeArea: true,
    barrierDismissible: !isForceUpdate,
    builder: (BuildContext dialogContext) {
      return Center(
        child: AlertDialog(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          content: Container(
            width: 0.9.sw,
            padding: EdgeInsets.all(10.h),
            child: Column(
              spacing: 10,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Close Button
                // Align(
                //   alignment: Alignment.topRight,
                //   child: IconButton(
                //     icon: const CustomSvgAsset.asset(
                //         svgPath: AssetsManager.closeSvg),
                //     onPressed: () => Navigator.pop(context),
                //   ),
                // ),
                const Icon(Icons.info_rounded, size: 50),

                Text(message, textAlign: TextAlign.center, style: font16w600),
                10.hSpace,
                // Action Button
                AppButton(text: 'update', onPressed: () => openAppStore()),
                if (!isForceUpdate)
                  AppButton(
                    text: 'skip',
                    onPressed: () => context.pop(),
                    textColor: AppLightColors.black,
                    borderColor: AppLightColors.black,
                    color: AppLightColors.white,
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

void openAppStore() async {
  final String url = Platform.isIOS
      ? AppStrings.appStoreUrl
      : AppStrings.googlePlayUrl;

  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } else {
    safePrint("Could not launch $url");
  }
}
