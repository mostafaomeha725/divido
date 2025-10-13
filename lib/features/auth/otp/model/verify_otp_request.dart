class VerifyOtpRequest {
  final String phoneNumber;
  final String code;
  final String otpType;

  VerifyOtpRequest({
    required this.phoneNumber,
    required this.code,
    required this.otpType,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone_number': phoneNumber,
      'code': code,
      'purpose': otpType,
    };
  }
}
