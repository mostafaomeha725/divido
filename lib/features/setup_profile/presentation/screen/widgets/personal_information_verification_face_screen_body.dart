import 'dart:io';

import 'package:camera/camera.dart';
import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/data/manager/profile_setup_data_manager.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/main_steps_widget.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/tips_image_id.dart';
import 'package:divido/generated/l10n.dart';
import 'package:divido/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PersonalInformationVerificationFaceScreenBody
    extends StatefulWidget {
  const PersonalInformationVerificationFaceScreenBody({super.key});

  @override
  State<PersonalInformationVerificationFaceScreenBody>
  createState() =>
      _PersonalInformationVerificationFaceScreenBodyState();
}

class _PersonalInformationVerificationFaceScreenBodyState
    extends State<PersonalInformationVerificationFaceScreenBody> {
  final _dataManager = ProfileSetupDataManager();
  bool _hasCapturedImage = false;

  Future<void> _captureImage() async {
    controller?.takePicture().then((value) {
      _dataManager.updatePersonImage(File(value.path));

      setState(() {
        _hasCapturedImage = true;
      });
      // Navigate to next screen
      GoRouter.of(
        context,
      ).push(Routes.personalInformationVerificationFrontId);
    });

    // final image = await ImagePickerService.pickImageFromCamera();
    // if (image != null) {
    //   _dataManager.updatePersonImage(image);
    //   setState(() {
    //     _hasCapturedImage = true;
    //   });
    //   // Navigate to next screen
    //   GoRouter.of(
    //     context,
    //   ).push(Routes.personalInformationVerificationFrontId);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: AppText(S().regulationMessage),
                ),
                SizedBox(height: 24.h),
                MainStepsWidget(progressone: 1),
                const Divider(color: Colors.grey, thickness: 0.4),
                SizedBox(height: 16.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppText(
                    S().identityVerification,
                    style: font18w500,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 4.h,
                  ),
                  child: AppText(
                    S().idInstruction,
                    style: font14w400.copyWith(
                      color: Color(0xff8A8A8A),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      controller?.value.isInitialized ?? false
                          ? Container(
                              height: 330.h,
                              width: 380.w,
                              padding: EdgeInsets.all(10.h),
                              child: CameraPreview(controller!),
                            )
                          : SizedBox.shrink(),
                      AppAsset(
                        assetName: 'gril',
                        width: 380.w,
                        height: 330.h,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 8.h,
                  ),
                  child: AppText(S().tipsTitle, style: font18w700),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: [
                      TipsImageId(
                        assetsName: Assets.notcropped,
                        text: S().notCropped,
                      ),
                      Spacer(),
                      TipsImageId(
                        assetsName: Assets.notblurry,
                        text: S().notBlurry,
                      ),
                      Spacer(),
                      TipsImageId(
                        assetsName: Assets.noreflections,
                        text: S().noReflections,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: ButtonLeftIcon.icon(
                    width: double.infinity,
                    onPressed: _captureImage,
                    text: _hasCapturedImage ? 'Retake' : S().capture,
                    textSize: 20.sp,
                    color: Color(0xffFF7000),
                    height: 52.h,
                    child: AppSVG(
                      assetName: Assets.camera,
                      width: 25.w,
                      height: 25.h,
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  CameraController? controller;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  Future<void> initCamera() async {
    controller = CameraController(cameras[1], ResolutionPreset.max);
    controller
        ?.initialize()
        .then((_) {
          if (!mounted) {
            return;
          }
          setState(() {});
        })
        .catchError((Object e) {
          if (e is CameraException) {
            switch (e.code) {
              case 'CameraAccessDenied':
                // Handle access errors here.
                break;
              default:
                // Handle other errors here.
                break;
            }
          }
        });
  }
}
