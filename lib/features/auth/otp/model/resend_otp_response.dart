class ResendOtpResponse {
  final bool success;
  final String message;
  final ResendOtpData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  ResendOtpResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory ResendOtpResponse.fromJson(Map<String, dynamic> json) {
    return ResendOtpResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? ResendOtpData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
      'errors': errors,
      'meta': meta,
    };
  }
}

class ResendOtpData {
  final bool otpSent;
  final int expiresIn;

  ResendOtpData({required this.otpSent, required this.expiresIn});

  factory ResendOtpData.fromJson(Map<String, dynamic> json) {
    return ResendOtpData(
      otpSent: json['otp_sent'] ?? false,
      expiresIn: json['expires_in'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'otp_sent': otpSent, 'expires_in': expiresIn};
  }
}
