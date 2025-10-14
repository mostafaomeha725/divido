class VerifyOtpResponse {
  final bool success;
  final String message;
  final VerifyOtpData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  VerifyOtpResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? VerifyOtpData.fromJson(json['data'])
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

class VerifyOtpData {
  final bool verified;
  final String token;
  final String resetToken;

  VerifyOtpData({
    required this.verified,
    required this.token,
    required this.resetToken,
  });

  factory VerifyOtpData.fromJson(Map<String, dynamic> json) {
    return VerifyOtpData(
      verified: json['verified'] ?? false,
      resetToken: json['reset_token'] ?? '',
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'verified': verified, 'token': token};
  }
}
