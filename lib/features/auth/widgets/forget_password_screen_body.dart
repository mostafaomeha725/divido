import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/forget_password/cubit/forgot_password_cubit.dart';
import 'package:divido/features/auth/otp/model/otp_args.dart';
import 'package:divido/features/auth/reset_password/model/reset_password_args.dart';
import 'package:divido/features/auth/widgets/phone_number_text_field.dart';
import 'package:divido/features/auth/widgets/title_textfield.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordScreenBody extends StatefulWidget {
  const ForgetPasswordScreenBody({super.key});

  @override
  State<ForgetPasswordScreenBody> createState() =>
      _ForgetPasswordScreenBodyState();
}

class _ForgetPasswordScreenBodyState
    extends State<ForgetPasswordScreenBody> {
  String countryCode = '20';
  final TextEditingController phoneController =
      TextEditingController();

  late ForgotPasswordCubit forgotPasswordCubit;
  String? resetToken;

  @override
  void initState() {
    super.initState();
    forgotPasswordCubit = context.read<ForgotPasswordCubit>();
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) async {
        if (state is ForgotPasswordSuccess) {
          resetToken = state.resetToken;
          final verified =
              await context.push(
                    Routes.otpScreen,
                    extra: OtpArgs(
                      phoneNumber: phoneController.text,
                      countryCode: countryCode,
                    ),
                  )
                  as bool? ??
              false;

          if (context.mounted && verified && resetToken != null) {
            context.push(
              Routes.resetPasswordScreen,
              extra: ResetPasswordArgs(resetToken: resetToken!),
            );
          }
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Column(
          children: [
            SizedBox(height: 22.h),
            AppText(S.of(context).forgotPassword, style: font24w700),
            SizedBox(height: 8.h),
            AppText(
              S().enterPhone,
              style: font18w500,
              overflow: TextOverflow.visible,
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
            AppButton(
              text: S.of(context).sendCode,
              textSize: 20.sp,
              textWeight: FontWeight.w500,
              color: const Color(0xffFF7000),
              onPressed: () {
                forgotPassword();
              },
            ),
          ],
        ),
      ),
    );
  }

  void forgotPassword() {
    forgotPasswordCubit.forgotPassword(
      countryCode,
      phoneController.text,
    );
  }
}
