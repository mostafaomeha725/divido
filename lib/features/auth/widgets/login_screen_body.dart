import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/login/cubit/login_cubit.dart';
import 'package:divido/features/auth/widgets/phone_number_text_field.dart';
import 'package:divido/features/auth/widgets/title_textfield.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreenBody extends StatefulWidget {
  const LoginScreenBody({super.key});

  @override
  State<LoginScreenBody> createState() => _LoginScreenBodyState();
}

class _LoginScreenBodyState extends State<LoginScreenBody> {
  String countryCode = '20';
  bool obscurePassword = true;
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  late LoginCubit loginCubit;

  @override
  void initState() {
    super.initState();
    loginCubit = context.read<LoginCubit>();
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 22.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: AppText(S.of(context).welcomeBack, style: font24w700),
            ),
            SizedBox(height: 26.h),

            TitleTextfield(text: S.of(context).phoneNumber),
            SizedBox(height: 4.h),
            PhoneNumberTextField(
              phonecontroller: phoneController,
              onCountrySelected: (country) {
                countryCode = country.phoneCode;
              },
            ),

            SizedBox(height: 22.h),
            TitleTextfield(text: S().password),
            SizedBox(height: 4.h),
            AppFormField(
              maxLines: 1,
              controller: passwordController,

              hintText: '••••••••',
              obsecureText: obscurePassword,
              keyboardType: TextInputType.visiblePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword ? Icons.visibility_off : Icons.visibility,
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

            SizedBox(height: 16.h),
            GestureDetector(
              onTap: () {
                GoRouter.of(context).push(Routes.forgetPassowrdScreen);
              },
              child: AppText(
                alignment: AlignmentDirectional.center,
                S().forgotPassword,
                style: font16w400.copyWith(color: const Color(0xffFF7000)),
              ),
            ),

            SizedBox(height: 24.h),
            AppButton(
              text: S.of(context).login,
              textSize: 20.sp,
              textWeight: FontWeight.w500,
              color: const Color(0xffFF7000),
              onPressed: () {
                // GoRouter.of(
                //   context,
                // ).push(Routes.personalInformationScreen);
                login();
              },
            ),

            SizedBox(height: 22.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  "${S().dontHaveAccount} ",
                  style: font18w400.copyWith(color: const Color(0xff8a8a8a)),
                ),
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(Routes.registerScreen);
                  },
                  child: AppText(
                    S().signUp,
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

            // DividerWidget(),
            // SizedBox(height: 16.h),

            // Column(
            //   children: [
            //     BouncingSocialButton(
            //       text: S().continueWithGoogle,
            //       assetName: Assets.google,
            //       onTap: () {},
            //     ),
            //     SizedBox(height: 16.h),
            //     BouncingSocialButton(
            //       text: S().continueWithFacebook,
            //       assetName: Assets.facebook,
            //       onTap: () {},
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  void login() {
    loginCubit.login(
      countryCode,
      phoneController.text,
      passwordController.text,
    );
  }
}
