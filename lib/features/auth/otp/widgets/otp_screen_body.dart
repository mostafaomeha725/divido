import 'dart:async';

import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/bouncing_widgets.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/auth/otp/cubit/verify_otp_cubit.dart';
import 'package:divido/features/auth/otp/model/otp_args.dart';
import 'package:divido/features/auth/otp/widgets/pin_code_field.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OtpScreenBody extends StatefulWidget {
  final OtpArgs args;

  const OtpScreenBody({super.key, required this.args});

  @override
  State<OtpScreenBody> createState() => _OtpScreenBodyState();
}

class _OtpScreenBodyState extends State<OtpScreenBody> {
  int _secondsRemaining = 120;
  bool canResend = false;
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
        canResend = true;
        setState(() {});
      } else {
        setState(() {
          _secondsRemaining--;
          canResend = false;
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
        phoneNumber: widget.args.phoneNumber.replaceAll('+', ''),
        code: _otpCode,
        otpType: widget.args.otpType,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyOtpCubit, VerifyOtpState>(
      listener: (context, state) {
        if (state is VerifyOtpSuccess) {
          // Navigate to next screen after successful verification
          context.pop(state.token);
        }
        if (state is ResendOtpSuccess) {
          canResend = false;
          setState(() {});
          _startTimer();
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
              widget.args.phoneNumber,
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
            if (canResend)
              BounceIt(
                onPressed: () {
                  context.read<VerifyOtpCubit>().resendOtp(
                    countryCode: widget.args.countryCode,
                    phoneNumber: widget.args.phoneNumber,
                  );
                },
                child: AppText(
                  S().resendCode,
                  style: font18w400.copyWith(
                    color: const Color(0xffFF7000),
                  ),
                  alignment: AlignmentDirectional.center,
                ),
              )
            else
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
