class ResendOtpRequest {
  final String countryCode;
  final String phoneNumber;

  ResendOtpRequest({
    required this.countryCode,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {'country_code': countryCode, 'phone_number': phoneNumber};
  }
}
