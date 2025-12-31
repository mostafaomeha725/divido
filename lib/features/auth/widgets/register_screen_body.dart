import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/core/utils/validators.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/register/cubit/register_cubit.dart';
import 'package:divido/features/auth/widgets/Bouncing_Social_Button.dart';
import 'package:divido/features/auth/widgets/divider_widget.dart';
import 'package:divido/features/auth/widgets/phone_number_text_field.dart';
import 'package:divido/features/auth/widgets/title_textfield.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterScreenBody extends StatefulWidget {
  const RegisterScreenBody({super.key});

  @override
  State<RegisterScreenBody> createState() =>
      _RegisterScreenBodyState();
}

class _RegisterScreenBodyState extends State<RegisterScreenBody> {
  final TextEditingController phoneController =
      TextEditingController();
  final TextEditingController passwordController =
      TextEditingController();
  final TextEditingController fullnameController =
      TextEditingController();
  final TextEditingController emailController =
      TextEditingController();

  bool obscurePassword = true;
  String countryCode = '20'; // Default to Egypt

  @override
  void initState() {
    super.initState();
    passwordController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    fullnameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final password = passwordController.text;
    final passwordErrors = Validators.getPasswordValidationErrors(
      password,
    );
    final allConditions = PasswordConditions.getAllConditions();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 22.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: AppText(
                S.of(context).createAccount,
                style: font24w700,
              ),
            ),
            SizedBox(height: 8.h),
            AppText(S().startOwningRealEstate, style: font18w500),

            SizedBox(height: 26.h),
            TitleTextfield(text: S.of(context).fullName),
            SizedBox(height: 4.h),
            AppFormField(
              maxLines: 1,
              controller: fullnameController,
              hintText: S.of(context).fullName,
              keyboardType: TextInputType.name,
              fillColor: Colors.grey.shade200,
              borderColor: Colors.transparent,
              contentPadding: EdgeInsets.symmetric(
                vertical: 24.h,
                horizontal: 16.w,
              ),
            ),

            SizedBox(height: 22.h),
            TitleTextfield(text: S.of(context).email),
            SizedBox(height: 4.h),
            AppFormField(
              maxLines: 1,
              controller: emailController,
              hintText: S.of(context).email,
              keyboardType: TextInputType.emailAddress,
              fillColor: Colors.grey.shade200,
              borderColor: Colors.transparent,
              contentPadding: EdgeInsets.symmetric(
                vertical: 24.h,
                horizontal: 16.w,
              ),
            ),

            SizedBox(height: 22.h),
            TitleTextfield(text: S.of(context).phoneNumber),
            SizedBox(height: 4.h),
            PhoneNumberTextField(
              phonecontroller: phoneController,
              onCountrySelected: (country) {
                setState(() {
                  countryCode = '+${country.phoneCode}';
                });
              },
            ),

            SizedBox(height: 22.h),
            TitleTextfield(text: S.of(context).password),
            SizedBox(height: 4.h),
            AppFormField(
              maxLines: 1,
              controller: passwordController,
              hintText: '••••••••',
              obsecureText: obscurePassword,
              keyboardType: TextInputType.visiblePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              ),
              fillColor: Colors.grey.shade200,
              borderColor: Colors.transparent,
              contentPadding: EdgeInsets.symmetric(
                vertical: 24.h,
                horizontal: 16.w,
              ),
            ),

            SizedBox(height: 10.h),

            ...allConditions.map((condition) {
              final isMet = !passwordErrors.contains(condition);
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: Row(
                  children: [
                    Icon(
                      isMet
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: isMet ? Colors.green : Colors.grey,
                      size: 18,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      condition,
                      style: TextStyle(
                        color: isMet ? Colors.green : Colors.grey,
                        fontWeight: isMet
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),

            SizedBox(height: 24.h),
            AppButton(
              text: S.of(context).signUp,
              textSize: 20.sp,
              textWeight: FontWeight.w500,
              color: const Color(0xffFF7000),
              onPressed: () {
                if (_isFormValid()) {
                  _register();
                }
              },
            ),

            SizedBox(height: 22.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  "${S().alreadyhaveaccount} ",
                  style: font18w400.copyWith(
                    color: const Color(0xff8a8a8a),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(Routes.loginScreen);
                  },
                  child: AppText(
                    S().login,
                    style: font18w400.copyWith(
                      color: const Color(0xffFF7000),
                      decoration: TextDecoration.underline,
                      decorationColor: const Color(0xffFF7000),
                      decorationThickness: 1.5,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),
            DividerWidget(),
            SizedBox(height: 16.h),
            Column(
              children: [
                BouncingSocialButton(
                  text: S().continueWithGoogle,
                  assetName: Assets.google,
                  onTap: () {},
                ),
                SizedBox(height: 16.h),
                BouncingSocialButton(
                  text: S().continueWithFacebook,
                  assetName: Assets.facebook,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  bool _isFormValid() {
    if (fullnameController.text.isEmpty) {
      showError(S.of(context).fullNameRequired);
      return false;
    }
    if (emailController.text.isEmpty) {
      showError(S.of(context).emailRequired);
      return false;
    }
    if (!Validators.isValidEmail(emailController.text)) {
      showError(S.of(context).invalidEmail);
      return false;
    }

    if (phoneController.text.isEmpty) {
      showError(S.of(context).phoneNumberRequired);
      return false;
    }
    if (!Validators.isPhoneNumberValid(
      phoneController.text,
      countryCode,
    )) {
      showError(S.of(context).invalidPhoneNumber);
      return false;
    }
    if (passwordController.text.isEmpty) {
      showError(S.of(context).passwordRequired);
      return false;
    }
    if (Validators.getPasswordValidationErrors(
      passwordController.text,
    ).isNotEmpty) {
      showError(S.of(context).passwordDoesNotMeetRequirements);
      return false;
    }

    return true;

    // return fullnameController.text.isNotEmpty &&
    //     emailController.text.isNotEmpty &&
    //     Validators.isValidEmail(emailController.text) &&
    //     phoneController.text.isNotEmpty &&
    //     Validators.isPhoneNumberValid(
    //       phoneController.text,
    //       countryCode,
    //     ) &&
    //     passwordController.text.isNotEmpty &&
    //     Validators.getPasswordValidationErrors(
    //       passwordController.text,
    //     ).isEmpty;
  }

  void _register() {
    final registerCubit = context.read<RegisterCubit>();
    registerCubit.register(
      fullName: fullnameController.text.trim(),
      email: emailController.text.trim(),
      countryCode: countryCode,
      phoneNumber: phoneController.text.trim(),
      password: passwordController.text,
    );
  }
}
