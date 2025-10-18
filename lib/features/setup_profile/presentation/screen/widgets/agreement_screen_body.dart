import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/data/manager/profile_setup_data_manager.dart';
import 'package:divido/features/setup_profile/presentation/screen/cubit/setup_profile_cubit.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/main_steps_widget.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_successful_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'agree_and_condition.dart';

class AgreementScreenBody extends StatefulWidget {
  const AgreementScreenBody({super.key});

  @override
  State<AgreementScreenBody> createState() =>
      _AgreementScreenBodyState();
}

class _AgreementScreenBodyState extends State<AgreementScreenBody> {
  final cubit = sl<SetupProfileCubit>();

  bool allChecked = false;
  final _dataManager = ProfileSetupDataManager();

  void updateAllChecked(bool isAllChecked) {
    setState(() {
      allChecked = isAllChecked;
    });
  }

  Future<void> _submitProfile() async {
    final data = _dataManager.data;

    if (data.dateOfBirth == null || data.jobStatus == null) {
      // Show error - missing required data
      return;
    }

    await cubit.setupProfile(
      dateOfBirth: data.dateOfBirth!,
      jobStatus: data.jobStatus!,
      personImage: data.personImage,
      idFront: data.idFront,
      idBack: data.idBack,
      passport: data.passport,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => cubit,
      child: BlocListener<SetupProfileCubit, SetupProfileState>(
        listener: (context, state) {
          if (state is SetupProfileSuccess) {
            ShowSuccessfulSheet.showSuccessfulSheet(context: context);
            // Clear the data after successful submission
            _dataManager.clearData();
            // Navigate to main screen
            // GoRouter.of(context).go(Routes.mainNavigationScreen);
          }
        },
        child: Column(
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
                    MainStepsWidget(progressone: 1, progresstwo: 1),
                    const Divider(color: Colors.grey, thickness: 0.4),
                    SizedBox(height: 24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: AppText(
                        S().youreAlmostDone,
                        style: font18w500,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: AppText(
                        S().legalCheckNotice,
                        style: font14w400.copyWith(
                          color: const Color(0xff8A8A8A),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    AgreeAndCondition(
                      onStatusChanged: updateAllChecked,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.0.w),
              child:
                  BlocBuilder<SetupProfileCubit, SetupProfileState>(
                    builder: (context, state) {
                      final isLoading = state is SetupProfileLoading;

                      return ButtonLeftIcon.icon(
                        width: double.infinity,
                        text: isLoading
                            ? 'Submitting...'
                            : S().agreeAndSubmit,
                        onPressed: () {
                          if (allChecked && !isLoading) {
                            _submitProfile();
                          }
                        },
                        color: allChecked && !isLoading
                            ? const Color(0xffFF7000)
                            // ignore: deprecated_member_use
                            : const Color(
                                0xffFF7000,
                              ).withValues(alpha: 0.3),
                        textColor: Colors.white,
                        radius: 12.r,
                        height: 50.h,
                        textSize: 16.sp,
                        textWeight: FontWeight.w500,
                        child: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                              ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
