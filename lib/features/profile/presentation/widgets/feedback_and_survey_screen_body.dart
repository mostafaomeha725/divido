import 'dart:io';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/helpers/helpers.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/account_info/account_info_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/upload_image_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeedbackAndSurveyScreenBody extends StatefulWidget {
  const FeedbackAndSurveyScreenBody({super.key});

  @override
  State<FeedbackAndSurveyScreenBody> createState() =>
      _FeedbackAndSurveyScreenBodyState();
}

class _FeedbackAndSurveyScreenBodyState
    extends State<FeedbackAndSurveyScreenBody> {
  File? _selectedImage;
  final TextEditingController _feedbackController = TextEditingController();

  Future<void> _pickImage() async {
    final File? image = await Helpers.pickImage();

    if (!mounted || image == null) {
      return;
    }

    setState(() {
      _selectedImage = image;
    });
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountInfoCubit, AccountInfoState>(
      builder: (context, state) {
        final String displayName;
        if (state is AccountInfoSuccess) {
          displayName = state.accountInfo.fullName;
        } else {
          displayName = 'Username';
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(S.of(context).feedbackYourName, style: font16w700),
              SizedBox(height: 10.h),
              AppText(
                displayName,
                style: font14w500.copyWith(color: const Color(0xff4B5563)),
              ),
              SizedBox(height: 22.h),
              Row(
                children: [
                  AppText(S.of(context).feedbackUploadImage, style: font16w700),
                  SizedBox(width: 4.w),
                  AppText(
                    S.of(context).feedbackOptional,
                    style: font12w400.copyWith(color: const Color(0xff8A8A8A)),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              UploadImageCard(onTap: _pickImage, selectedImage: _selectedImage),
              SizedBox(height: 22.h),
              AppText(S.of(context).feedbackYourFeedback, style: font16w700),
              SizedBox(height: 10.h),
              AppFormField(
                controller: _feedbackController,
                hintText: S.of(context).writeYourFeedbackHint,
                fillColor: const Color(0xffEFEFEF),
                borderColor: const Color(0xffE1E1E1),
                radius: 14.r,
                minLines: 5,
                maxLines: 5,

                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 12.h,
                ),
              ),
              SizedBox(height: 30.h),
              AppButton(
                text: S.of(context).feedbackSubmit,
                textSize: 14.sp,
                textWeight: FontWeight.w500,
                color: const Color(0xffFF7000),
                radius: 14.r,
                height: 50.h,
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    );
  }
}
