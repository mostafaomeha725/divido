part of 'verify_otp_cubit.dart';

abstract class VerifyOtpState {}

class VerifyOtpInitial extends VerifyOtpState {}

class VerifyOtpLoading extends VerifyOtpState {}

class VerifyOtpSuccess extends VerifyOtpState {
  final String message;
  final String token;

  VerifyOtpSuccess({required this.message, required this.token});
}

class VerifyOtpFailure extends VerifyOtpState {
  final String message;

  VerifyOtpFailure(this.message);
}

class ResendOtpLoading extends VerifyOtpState {}

class ResendOtpSuccess extends VerifyOtpState {
  final String message;
  final int expiresIn;

  ResendOtpSuccess({required this.message, required this.expiresIn});
}

class ResendOtpFailure extends VerifyOtpState {
  final String message;

  ResendOtpFailure(this.message);
}
