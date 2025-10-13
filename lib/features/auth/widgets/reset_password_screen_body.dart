import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/reset_password/cubit/reset_password_cubit.dart';
import 'package:divido/features/auth/reset_password/model/reset_password_args.dart';
import 'package:divido/features/auth/widgets/title_textfield.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordScreenBody extends StatefulWidget {
  final ResetPasswordArgs? args;

  const ResetPasswordScreenBody({super.key, this.args});

  @override
  State<ResetPasswordScreenBody> createState() =>
      _ResetPasswordScreenBodyState();
}

class _ResetPasswordScreenBodyState
    extends State<ResetPasswordScreenBody> {
  final TextEditingController passwordController =
      TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  late ResetPasswordCubit resetPasswordCubit;

  @override
  void initState() {
    super.initState();
    resetPasswordCubit = context.read<ResetPasswordCubit>();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    if (passwordController.text.isEmpty ||
        confirmpasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    if (passwordController.text != confirmpasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    if (passwordController.text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must be at least 8 characters'),
        ),
      );
      return;
    }

    if (widget.args?.resetToken == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reset token is missing')),
      );
      return;
    }

    resetPasswordCubit.resetPassword(
      resetToken: widget.args!.resetToken,
      newPassword: passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state is ResetPasswordSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
          // Navigate back to login screen
          context.go(Routes.loginScreen);
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Column(
          children: [
            SizedBox(height: 22.h),
            AppText(
              S.of(context).createNewPassword,
              style: font24w700,
            ),
            SizedBox(height: 8.h),
            AppText(
              S().enterStrongPassword,
              style: font18w500,
              overflow: TextOverflow.visible,
            ),

            SizedBox(height: 26.h),
            TitleTextfield(text: S.of(context).newPassword),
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

            SizedBox(height: 26.h),
            TitleTextfield(text: S.of(context).confirmNewPassword),
            SizedBox(height: 4.h),

            AppFormField(
              maxLines: 1,
              controller: confirmpasswordController,
              hintText: '••••••••',
              obsecureText: obscureConfirmPassword,
              keyboardType: TextInputType.visiblePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    obscureConfirmPassword = !obscureConfirmPassword;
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
            SizedBox(height: 22.h),
            BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
              builder: (context, state) {
                return AppButton(
                  text: state is ResetPasswordLoading
                      ? 'Resetting...'
                      : S.of(context).confirm,
                  textSize: 20.sp,
                  textWeight: FontWeight.w500,
                  color: const Color(0xffFF7000),
                  onPressed: state is ResetPasswordLoading
                      ? null
                      : _resetPassword,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
