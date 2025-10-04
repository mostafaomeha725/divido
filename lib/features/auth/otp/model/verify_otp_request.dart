class VerifyOtpRequest {
  final String phoneNumber;
  final String code;

  VerifyOtpRequest({required this.phoneNumber, required this.code});

  Map<String, dynamic> toJson() {
    return {'phone_number': phoneNumber, 'code': code};
  }
}
