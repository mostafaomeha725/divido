import 'dart:async';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/otp/presentation/screen/widgets/pin_code_field.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetOtpScreenBody extends StatefulWidget {
  const ResetOtpScreenBody({super.key});

  @override
  State<ResetOtpScreenBody> createState() => _ResetOtpScreenBodyState();
}

class _ResetOtpScreenBodyState extends State<ResetOtpScreenBody> {
  int _secondsRemaining = 120;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: Column(
        children: [
          SizedBox(height: 22.h),
          AppText(S.of(context).codeVerification, style: font24w700),
          SizedBox(height: 8.h),
          AppText(
            S().codeSentTo,
            style: font18w500,
            overflow: TextOverflow.visible,
          ),
          AppText(
            '+201289***** ',
            style: font16w400.copyWith(color: const Color(0xffFF7000)),
          ),
          SizedBox(height: 26.h),
          const PinCodeField(),
          SizedBox(height: 12.h),
          AppButton(
            text: S.of(context).verify,
            textSize: 20.sp,
            textWeight: FontWeight.w500,
            color: const Color(0xffFF7000),
            onPressed: () {},
          ),
          SizedBox(height: 16.h),
          AppText(
            S().didntReceiveCode,
            style: font18w400.copyWith(color: const Color(0xff8a8a8a)),
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText(
                S().resendCode,
                style: font18w400.copyWith(color: const Color(0xff8a8a8a)),
                alignment: AlignmentDirectional.center,
              ),
              AppText(
                " $_secondsRemaining",
                style: font18w400.copyWith(color: const Color(0xffFF7000)),
                alignment: AlignmentDirectional.center,
              ),
              AppText(
                " s",
                style: font18w400.copyWith(color: const Color(0xff8a8a8a)),
                alignment: AlignmentDirectional.center,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
