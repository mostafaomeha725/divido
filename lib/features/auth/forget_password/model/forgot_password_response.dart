class ForgotPasswordResponse {
  final bool success;
  final String message;
  final ForgotPasswordData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  ForgotPasswordResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? ForgotPasswordData.fromJson(json['data'])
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

class ForgotPasswordData {
  final String resetToken;
  final int expiresIn;

  ForgotPasswordData({
    required this.resetToken,
    required this.expiresIn,
  });

  factory ForgotPasswordData.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordData(
      resetToken: json['reset_token'] ?? '',
      expiresIn: json['expires_in'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'reset_token': resetToken, 'expires_in': expiresIn};
  }
}
