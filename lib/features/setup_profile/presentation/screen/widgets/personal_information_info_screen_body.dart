import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/main_steps_widget.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/option_box.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/personal_info_under.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PersonalInformationInfoScreenBody extends StatelessWidget {
  const PersonalInformationInfoScreenBody({super.key});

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

              MainStepsWidget(progressone: 0.5),
              const Divider(color: Colors.grey, thickness: 0.4),
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: AppText(S().jobStatusTitle, style: font18w500),
              ),
              const OptionBox(),
            ],
          ),
        ),
        PersonalInfoUnder(
          isSkip: false,
          onPressed: () {
            GoRouter.of(
              context,
            ).push(Routes.personalInformationVerificationMethod);
          },
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
