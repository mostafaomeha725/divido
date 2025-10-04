import 'dart:async';

import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/otp/cubit/verify_otp_cubit.dart';
import 'package:divido/features/auth/otp/presentation/screen/widgets/pin_code_field.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OtpScreenBody extends StatefulWidget {
  final String phoneNumber;

  const OtpScreenBody({super.key, required this.phoneNumber});

  @override
  State<OtpScreenBody> createState() => _OtpScreenBodyState();
}

class _OtpScreenBodyState extends State<OtpScreenBody> {
  int _secondsRemaining = 120;
  Timer? _timer;
  String _otpCode = '';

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

  void _verifyOtp() {
    if (_otpCode.length == 4) {
      context.read<VerifyOtpCubit>().verifyOtp(
        phoneNumber: widget.phoneNumber.replaceAll('+', ''),
        code: _otpCode,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyOtpCubit, VerifyOtpState>(
      listener: (context, state) {
        if (state is VerifyOtpSuccess) {
          // Navigate to next screen after successful verification
          context.pop(true);
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Column(
          children: [
            SizedBox(height: 22.h),
            AppText(
              S.of(context).codeVerification,
              style: font24w700,
            ),
            SizedBox(height: 8.h),
            AppText(
              S().codeSentTo,
              style: font18w500,
              overflow: TextOverflow.visible,
            ),
            AppText(
              widget.phoneNumber,
              style: font16w400.copyWith(
                color: const Color(0xffFF7000),
              ),
            ),
            SizedBox(height: 26.h),
            PinCodeField(
              onChanged: (value) {
                setState(() {
                  _otpCode = value;
                });
              },
              onCompleted: (value) {
                setState(() {
                  _otpCode = value;
                });
                _verifyOtp();
              },
            ),
            SizedBox(height: 12.h),
            BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
              builder: (context, state) {
                return AppButton(
                  text: state is VerifyOtpLoading
                      ? 'Verifying...'
                      : S.of(context).verify,
                  textSize: 20.sp,
                  textWeight: FontWeight.w500,
                  color: const Color(0xffFF7000),
                  onPressed: state is VerifyOtpLoading
                      ? null
                      : (_otpCode.length == 4 ? _verifyOtp : null),
                );
              },
            ),
            SizedBox(height: 16.h),
            AppText(
              S().didntReceiveCode,
              style: font18w400.copyWith(
                color: const Color(0xff8a8a8a),
              ),
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  S().resendAfter,
                  style: font18w400.copyWith(
                    color: const Color(0xff8a8a8a),
                  ),
                  alignment: AlignmentDirectional.center,
                ),
                AppText(
                  " $_secondsRemaining",
                  style: font18w400.copyWith(
                    color: const Color(0xffFF7000),
                  ),
                  alignment: AlignmentDirectional.center,
                ),
                AppText(
                  " s",
                  style: font18w400.copyWith(
                    color: const Color(0xff8a8a8a),
                  ),
                  alignment: AlignmentDirectional.center,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
