import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/main_steps_widget.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/verification_box.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PersonalInformationVerificationMethodBody extends StatelessWidget {
  const PersonalInformationVerificationMethodBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: AppText(S().regulationMessage, maxLines: 2),
              ),
              SizedBox(height: 24.h),
              MainStepsWidget(progressone: 1),
              const Divider(color: Colors.grey, thickness: 0.4),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: AppText(S().chooseVerificationTitle, style: font18w500),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
                child: AppText(
                  S().chooseVerificationDescription,
                  style: font14w400.copyWith(color: Color(0xff8A8A8A)),
                  maxLines: 2,
                ),
              ),
              VerificationBox(
                text: S().nationalId,
                assetName: Assets.idCard,
                onTap: () {
                  GoRouter.of(
                    context,
                  ).push(Routes.personalInformationVerificationFace);
                },
              ),
              VerificationBox(
                text: S().passport,
                assetName: Assets.passport,
                onTap: () {
                  GoRouter.of(
                    context,
                  ).push(Routes.personalInformationVerificationPasspordScreen);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
