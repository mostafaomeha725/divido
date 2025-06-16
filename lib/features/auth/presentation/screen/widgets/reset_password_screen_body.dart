import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/presentation/screen/widgets/title_textfield.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPasswordScreenBody extends StatefulWidget {
  const ResetPasswordScreenBody({super.key});

  @override
  State<ResetPasswordScreenBody> createState() =>
      _ResetPasswordScreenBodyState();
}

class _ResetPasswordScreenBodyState extends State<ResetPasswordScreenBody> {
  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmpasswordController =
      TextEditingController();
  bool obscurePassword = true;

  @override
  void dispose() {
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: Column(
        children: [
          SizedBox(height: 22.h),
          AppText(S.of(context).createNewPassword, style: font24w700),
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

          SizedBox(height: 26.h),
          TitleTextfield(text: S.of(context).confirmNewPassword),
          SizedBox(height: 4.h),

          AppFormField(
            maxLines: 1,
            controller: confirmpasswordController,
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
          SizedBox(height: 22.h),
          AppButton(
            text: S.of(context).confirm,
            textSize: 20.sp,
            textWeight: FontWeight.w500,
            color: const Color(0xffFF7000),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
